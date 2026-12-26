/*
  Differences between the versions of the Yosys API

  This program is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.
*/
#ifndef GHDL_YOSYS_COMPAT_H
#define GHDL_YOSYS_COMPAT_H

#include "kernel/yosys.h"

#if __has_include("kernel/attributes/import_export.h")
#include "kernel/attributes/import_export.h"
#define GHDL_YOSYS_SRC_REF
#endif

YOSYS_NAMESPACE_BEGIN

//  Recent versions of Yosys don't store the attribute src in the dictionary
//  of the attributes.

static inline void set_any_attribute(RTLIL::Module *module, RTLIL::AttrObject &obj, RTLIL::IdString id, const RTLIL::Const &val)
{
#ifdef GHDL_YOSYS_SRC_REF
	import_attribute(AttrTarget(module, &obj), id, val);
#else
	(void)module;
	obj.attributes[id] = val;
#endif
}

static inline dict<RTLIL::IdString, RTLIL::Const> get_all_attributes(const RTLIL::Module *module, const RTLIL::AttrObject &obj)
{
#ifdef GHDL_YOSYS_SRC_REF
	return export_attributes(AttrSource(module, &obj)).to_dict();
#else
	(void)module;
	return obj.attributes;
#endif
}

YOSYS_NAMESPACE_END

#endif
