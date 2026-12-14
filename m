Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221969;
	b=cix6nJkgY7AMNU4wTTCV1mRJ7GOwkwGb16hDn7NNEOXq2iFxmN2rcOncJI5rBZC2IXYp
	 NYZhiGm5nUn6oz6HmOSuiCYw/EWgHdMPWz2T84hMWiohrCf7V2JWEa3fU+i6ZswPDdufC
	 ifVWG5Yh5CqKToHqy+1D+e3d93KDz3SDemdDd02KyFPl53sZagZhrjVr7G/KoSQvzAshn
	 uJNpct0Mj5NFRi2pVyXD95Rb+iIZCkrEhP8dVXFytTF5HRFEew+xPk+8nh4E1rtXHgBum
	 bK6yX8zaVN6VUrD9JxQUaE2g9VkpIMWV4sIeEt4FDhMuuQnMQkp6JyQliG0MUmlTUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
	b=diMJXwPG7biWymi+/kUYEoYqApHjNf4E4aYIkBPwk/idXbCL04BxlZoX6/q8AnH+bgbO
	 o66xAQ9J3qDgQ0tJL0twLnLnhbrQWB/jnKrvETZcJGeZnkL/OPOWTkNzxv59MB4P3xIKK
	 faNtAPufHbEXrd+vquQVIN15FEqDAPIzixb6gF9KWaVvYsj0BPzCBlQ2CtXFgtTv+WtSg
	 T/CZkp4inKpqk/LVCoqJpyw8WZdI+6unfxgrBqOKZPWTMmgD4Z6ODikxSVPikXkItp8to
	 sM8aXocu78TbAsB6Ters1TtC083PZzEyqpeD5Ppg6I+vqSbwegrAcyK7uXQXUqUe5JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+zSd29;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B80606A327
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+zSd29
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0918f9e6cso13167145ad.1
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221968; x=1797826768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=QN+zSd29U+pk9cMFeDzsE5JdKoccyz86EXvc2rRIdTDLtgy/vXFKSkAcXloRSi2SnJ
         0P4E794yMMgaLo7cs+Rxcqj4JLAmI9kt/NRCf6D5VbzULPl+2ozDQf7gSh9XEetXGjvm
         iHSq2+qHF9Nk5/NKyeBzGfetGnZHsM02o79x9wOguu//pGqzrcfbvyfhtXoWNxPDpDHa
         51ni+upeO7IHTTLdRUe9DD8f1vEFoZ6PskjiSnY+vGSvZYIx5bah2Ku6ipPs2hV/yA6I
         JsJA3MF0POiGcfFnCJvLC8Q215ATlTCBWV60DSu6SRcw2+uMiUV/M8xCXeWCOePjqzlV
         b5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221968; x=1797826768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=KZQsM39N1yKkloxXSSHrYIK6tk4pTdqmrVAArYc1LzkJFUcSrlOlxKmbzdUeVn7cTp
         cQya/wxOAP8gs+lKSAZwJqAO57r+eV2XNY5RMbjK0pHUIk/WrVIiu4H7usIC7k7WF4R1
         vFKu/0q/JrgKepk3dMluSt1uRq6ctzm6G6Xl5lByqbwlMxLEmpZTTtqkOWEwc0xMtZvj
         6NFNkb8aG1ayf+jMriZyDnGLQMxl2A5D9l3Kl60RBYspxWDqpVIoYRQE4n8PyY4CTYuU
         wYywOOl65nRb1HygVfL4NXxrIk0LWjSfFomPOpX1iPiMQ8cncyKnuaak+Z2KSnb7C2G0
         RdIQ==
X-Forwarded-Encrypted: i=1; AL+hErEs7rdZdXjb17BrqWGkX2LfJAHamXB1UOiYAaGzMyW7dL0lc46saa3xU3Zsuq5EdcFNSUINGRcdASXR@vger.kernel.org
X-Gm-Message-State: AB4q+uGC06XNHhwsD4Yy11fv0L1kn64LAADIUxj+aT+G0zxhAD+O8lWc
	M0DhMIdLUG7AhZd/Z5oqfaQzqWuv3qdSXqBQwK15UQnR6EeIuERLDhG5
X-Gm-Gg: AZFdTZd4SjnDSyqs/m/HJt32m/o1D8HjZM64n+dL0wmJyrbgD6Vk/Q2B4ST7am1edk6
	yw4qC1VkzJg+NdnxEqdYiTagzZcHBs+p87SyFUYYPKjAhIZ4H4zvJnEB2v5zVGbZipacZaFuxH5
	HwN38zkkasg89ZllNAomkx68vRRzOW0bt/ukPwuUXZgClUsgkUZemr+wZ5zMtuH1DnBEWj2dDzq
	RQgVZrmAEROfFM6aje/9mu5WSWQWcCw6l9mIMUhB1poTHWAjEX1hmhZ/AKvuxCzCEcvQCRdzjjs
	8smWmnq3RP9INXXymOeTtaObXq7LYIIUNeoj8DhHlpHQDKonMsEsZJ+vQlAxj+Z7duIGJyFPWyI
	26y8TJpWH8RmEidTv5EGstVgfeJxQD1Ywvij3TOs872g8V/wjk0qazwciuQC9Xwau4xgVZVMKzY
	kOLR0MyO9V5VGH2C+zlKv+HPvFsOrSujdAObEn6BxQ+JjKW4AT+raGH/3pZUDK/fHnQpCfm3FZo
	dEgI8w+6KBrpSS2b1WG3vForPlDmVthpTCHXGzE8XbHDHj4n1j6VQZiBkaSgN4CW441YVvsEIWG
	VOu0HJ/+JBlS9JwDPHjy1gOLIaMP9ClsGrQN3nH2FUqhd2jT8x4swvYDf47y1BCKG8Kg7EOrlo9
	LPTaBy966DeenBY3OxDELwUhnvvs+vW0FqUc2n2ELI0VZM798nNFIARTtDdw0vk299Q==
X-Received: by 2002:a17:903:3c67:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f49f544f80mr41693045ad.34.1797221968199;
        Sun, 13 Dec 2026 20:19:28 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:27 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:15 +0530
Message-ID: <20261214041917.2370-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__page_cache_alloc() is slated for removal [1], and its only callers
left are the two page allocations of ceph_pagelist. Patch 1 switches
them to alloc_page(). That also fixes their accounting with
CONFIG_MEM_ALLOC_PROFILING: today they are booked to a line of
pagemap.h (the /proc/allocinfo lines before and after are in the
patch). Patch 2 removes the function.

David Howells's ceph-iter work removes ceph_pagelist altogether [2].
This does not get in its way (it changes two lines that work deletes)
and lets __page_cache_alloc() go without waiting for it.

Patch 2 depends on patch 1. Both could go through the ceph tree with
an ack from the page cache side, or patch 2 can follow through mm once
patch 1 is in; whichever you prefer.

Based on v7.4-rc7. The patches also apply to the ceph testing branch,
mm-unstable and next-20261211 as of today, and none of those trees has
another user of __page_cache_alloc().

Testing (x86_64, GCC 15.2 and Clang 23.1):
- defconfig with CEPH_LIB and MEM_ALLOC_PROFILING builds without
  warnings after each patch, and the GCC kernels boot in QEMU.
- ceph_pagelist was exercised with a small test module (reserve,
  append, read back, release): /proc/allocinfo shows the pages at the
  two call sites, and at zero again after the release.
- allmodconfig with W=1, libceph as a module and built in: net/ceph/,
  fs/ceph/, drivers/block/rbd.o, mm/filemap.o and mm/readahead.o build
  without warnings, before and after.
- arm64 defconfig with Clang: the touched objects build.

Not tested: a Ceph cluster, other architectures, a whole allmodconfig
build. The test module is about 90 lines; I can send it if it is useful.

[1] https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu
[2] https://lore.kernel.org/20250313233341.1675324-21-dhowells@redhat.com

Aditya Merchant (2):
  libceph: use alloc_page() for ceph_pagelist pages
  mm: remove __page_cache_alloc()

 include/linux/pagemap.h | 5 -----
 net/ceph/pagelist.c     | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0

