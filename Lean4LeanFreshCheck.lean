/*
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
*/
-- Independent kernel (lean4lean) stage: imports the library root so one --fresh replay covers
-- every project module, including the root module Omega2, whose name is a prefix of its submodules
-- and which no other module imports.
import Omega2
