Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789060;
	b=rxkAzpjfm+srFa8t2AsrPmdnrVGTP39fD+QruoP7757BAudNURTO/BDlFJpGdfxo9EkD
	 Z5L5FTWF0FbsJ8IjA6QBzYsalaBbeRjEwzCojXl3cEr9h5ta0I9MJv9kS4La23dpmJuIL
	 t9ke/bWVgSt21/YVoWyeDxhmF+FyWamGHb10rD581wB199LFDuxS6/mzXT1IH77hd52ga
	 5VXm0kWgTGzGZw+pgdRFMejMh3kU8zu/+lqEAd954kwJWQm5ewGaa898Pfs6MMnMzavys
	 i/96pCk5/f3bMuN/DJjfu86LyzAAGfLk4ND0XNV8WEHOUnishKjlqkzaDfxRm7vOPMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0x6dqzqgyKt7XrGRj+dUC5l0sxuf/SuKW/c8Y9wuXEI=;
	b=aq9HIwccjqqP6OyXANtaJEy2lVV5CDp1AkJlx2LLIpoxvyEfkQSV4P7f2c+Rb+FuCJIk
	 3W9EalvQFMN4BZ7pcs7th0R6BAVYigNhCxq3B5dWzc6/ZNYC33f4t21Bjn2Mj7S1tuevI
	 /ZzJpibjG4/W629qh6HtJJAF2X3p2FO/mnvsni3fFX50yWI1H8A7irU5t2owl/pS3gvsa
	 yq7pkli/nvgMcwBN8fx4jOzeOZewTXNBNhrzFJm2Cx+CWbjMP1rSnH7jTVj4u4jFKSHqs
	 HWM8D/dnjYky0S6emz9Cjpzjt1mK2od4KCTlvoUSwkgSGLy8cep5FvC9b03q3gLt+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RCYWvS+S;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC37606A683
	for <ceph-devel@vger.kernel.org>; Fri,  1 Jan 2027 07:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC37606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RCYWvS+S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798789059; x=1830325059;
  h=date:from:to:cc:subject:message-id;
  bh=0x6dqzqgyKt7XrGRj+dUC5l0sxuf/SuKW/c8Y9wuXEI=;
  b=RCYWvS+SkLmI2aHTVG8ny7uR5BCWjvK6Re8pUQudjaf5T2rw9e9v+dlc
   VfZCjE0efjkFUOOuMjyvYuBvDZNkX9TR+sdmhwAwKLNNXhs7Z/+n9YF4q
   G385SlKnYqGq64v/aVUbf5T+CJ3cflkDOrzJeNBj+Mk1KEzxGM6chGgjZ
   qxP8/ppBnBCCSBvXYzIk3S8vOfGbr0wCow8OnjurjklI33m44SBZo/OG5
   tla2hizeCQC8JSyM+kjsk4u1BbZrnxoOoeAJmwyEarNjDQ4jocl5K+F36
   dujEJvI6LF+cBnbfn1u7qBs8zFHsxkYhN+zWyTbykv6pUw9D8ritSjESH
   g==;
X-CSE-ConnectionGUID: ltOOIYDwRuWuMhC3PjzFSw==
X-CSE-MsgGUID: IAIzNIlpQpSnpGsxIH2U8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7569181"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7569181"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:37:39 -0800
X-CSE-ConnectionGUID: Js5sT8k7QUCs9X4VuVuvPA==
X-CSE-MsgGUID: MhsUZFknTzmSM26PxwVENQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21081998"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 23:37:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXCg-000000000qf-2kWa;
	Fri, 01 Jan 2027 07:37:34 +0000
Date: Fri, 01 Jan 2027 08:37:27 +0100
From: kernel test robot <lkp@intel.com>
To: Max Kellermann <max.kellermann@ionos.com>
Cc: oe-kbuild-all@lists.linux.dev, ceph-devel@vger.kernel.org,
 Xiubo Li <xiubo.li@clyso.com>
Subject: [ceph-client:testing 7/68] fs/ceph/mds_client.c:1096:1-20:
 __verify_registered_session() asserts &mdsc->mutex is held but lacks
 __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
Message-ID: <20270101083452.2VCrWVMJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list

tree:   https://github.com/ceph/ceph-client.git testing
head:   127058de295206664fadfb9e80398bc4975ac0f5
commit: 5ea2c768b117b81a47561acbd7114ff1a9301238 [7/68] ceph: assert mdsc->mutex in __verify_registered_session()
config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101083452.2VCrWVMJ-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101083452.2VCrWVMJ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/ceph/mds_client.c:1096:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
   fs/ceph/mds_client.c:6495:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
   fs/ceph/mds_client.c:1909:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)

vim +1096 fs/ceph/mds_client.c

  1092	
  1093	static int __verify_registered_session(struct ceph_mds_client *mdsc,
  1094					       struct ceph_mds_session *s)
  1095	{
> 1096		lockdep_assert_held(&mdsc->mutex);
  1097	
  1098		if (s->s_mds >= mdsc->max_sessions ||
  1099		    mdsc->sessions[s->s_mds] != s)
  1100			return -ENOENT;
  1101		return 0;
  1102	}
  1103	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
