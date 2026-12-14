Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221975;
	b=uiA3unWe5bUZEbAf6/8nzoXPDzzbHmPgK3WU3tuA9nJe12hABJLTiYmgTAkDhYDlStKq
	 kHJHGelijniM7ol7bicoFd1XJLKSwXrHz/kpu89VHgiv2KHJpWKr5qdG2u5lGZ1FF5gtT
	 epp7/MVZLN9hHV6fwmNWHqub2yyoG6E+oqVvXKrs1Xp+gTxYfHL094NBJa3g5UNqCEjVg
	 1V6TvLxT+1NEPuIV9UcFepz4fUz+G61iqVRoLxidBvRsBJAtgynqbELdF16EEl4zaJA4d
	 /4hpWYyJbPTV4a2jKt6vSGktoXEVQl2TZBR9G4YIjKJPe9K93GScM8nHVM2lB72RHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
	b=tdTQXjQlOxLPQozct5uErQ0R9+OFwjfT5GCA5aVTxuHrXEE0f+JaMHF7ewaP3/VEsqzc
	 mquWtIBFS5UxUdygbY+ZYJv6eUYFNUFhRWAQbZfy8e+/KfYb0rEnG0EPjUj2tVmx8eT2V
	 cJIwQCzWG8/fDa4IgE+XQ/sJuuSRZRwCOKBgZj0l23VWGP3SdnuhLEDUj7Hx/vZ6BzkBR
	 vboleJ0MfJYlZgNiXgEzU9H53fiqRn6G3TCQhoIhRd4dgE1M/H4NvYOb9KfxzPDqbQrf+
	 S/8d5wM7yW36xpVBLG95olMK8A+JmjKQRHimzNYQh8tjOC6iPtHsYfPhGpLJ/mQkXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCj2n6eI;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDBD606A33A
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDBD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCj2n6eI
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f49818eabfso18763995ad.0
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221975; x=1797826775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=PCj2n6eIeMZmL4BvVSdbEBQt4dNqq/LVHbFU9//OL7VYAnYizT43F3lxIvNJxJCOLa
         RBf8/SQQjTO8APbf5LfVdzAUOmVkv6AXip8edCGAuYOE1a5xhONAk+1a5pkVxNO6LwzY
         FjBIKM7BB+52JEB5PKGFKkj63LnxqufSoCaTk4NnEvYQ8kgBR3FbHKR+AFsrbx/wzFrL
         EFRHSUSoZHlcVC6zyofhjsJ1LJki2zkNavWd4gvQ/YRe59yRRmR2mVS4lkBgVI7UtvIF
         lrRVG9ZjuGx/fi/v/6fueG8flyMvH16c5iCjWiQxDDG31iSH/3z6cp7XJpG4sVh0puGs
         MOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221975; x=1797826775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=0rker0jFCHtSFZHjACUtplCl/FBWdYK4qIqDk3xA03pMfe6YbGWFOcK1k9awrwHnJ+
         tal0118qrvw8n4rh7qmClLn3vJ8T5Hfw9hT6H4HluTDV/gbRGSA0VaZ4Of5Qj3KwuNHB
         cytVKPndZYwmjFPFsQVsGlJo36w4c9noz5mMF0LCasZN+7+eJuYiBer7Z6bYOUmSMo24
         X7K5LQR7L8DnvhUJOjpZPrjS+pLakbATAn8TyDCLZEmWydJXur1GDMoiTmpv8Rb6r2uI
         A8NJcmvXHUKHIkibW1f4PDSQ7mWIV/BUTcj09nnDXesnAoEwq5Tgknj08FMX7tO9yGXG
         Ew4w==
X-Forwarded-Encrypted: i=1; AL+hErH3Qhpm418QTyOWok+IBnWqrJSJkjJMxlSGRjxv2YRvoEhbQDVAbE1L32cQAVLfekNPrPZHXiKgAKrA@vger.kernel.org
X-Gm-Message-State: AB4q+uEDnbZzjaGG5WGEw8wticDEPDqDbhWM4YwBRUfbvdE86lucspp+
	uY/StCyrSmYoUsHg1Fqnl/UgHtJQ38fLkzmESapzgcw7UJTbVOqMmqHd
X-Gm-Gg: AZFdTZdMDyG1wS+r22DuRjuP27bPMITrxAPXMZwORT/1qvBYxcHkqGVMHFaYATdMX6Q
	6cEMPii9eZ5PuVj38q1Ly8jouaDlkG7qROBBkXb2H8pvqOk+yegHQw1el+tF1V+yS/qXxscR26o
	lGjMOrlDeLmbW/jAY279CTBkA8FWB/id57q5T5Sn1QKacil8/rqB864mvU4SliWi8cqEWRJK9ef
	H/MMT6dqefoVRGic95kQpuVxitaeMKrPnzci3a5pCEggI/rdCyXBVdFhdadHLQ/HykFWk8s4XzT
	dxvXRhd1tuzmHUxmrPwEpC3aWY5xKd6mBGzuk2cwBn0cbOAboRJlsxmf6vkI5mmNtz8NMSt4h+3
	iqZZR7XjZR8Tt5Anqsq9/CF0q/XRJLyWYSi/DW+IBuNnEADPDYeQU1S20Qvcy/U+ODknm7BNcY+
	eO4RkG0NIZr122GoV72C/3qkGfCBHdvX7bJ+fbIrk1W2h3n93f9pQipqHvyje5qTX2oTLytJ9DV
	iukzxn1uocTLuTeZuGPalqsQQ1WsPRLwH6f+lRIZupKF0iA8Tu8Jlt1vxb8h4pe9t8etoBThS9X
	WxCb+zIP43J3/5XtM1Ru3d8eKIXr1idGm4DnJlEbsFjv0nLnMt49yKuJHR/YDd4p4tvZNPtY33x
	OimiLZkOf6hRVbhIYuYnylYtCToB3Xgl/zlEKdxEhFr3qpZpo2WMfqM46o/pm1gD/Pw==
X-Received: by 2002:a17:902:d510:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f4a973bd5amr38981745ad.41.1797221974529;
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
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
Subject: [PATCH 1/2] libceph: use alloc_page() for ceph_pagelist pages
Date: Mon, 14 Dec 2026 09:49:16 +0530
Message-ID: <20261214041917.2370-2-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

ceph_pagelist_addpage() and ceph_pagelist_reserve() allocate the pages
of a pagelist with __page_cache_alloc(). These pages never enter the
page cache: they are kept on the pagelist through page->lru, mapped
with kmap() and freed with __free_page(). They do not need the cpuset
memory spread policy that __page_cache_alloc() applies, and
__page_cache_alloc() is slated for removal [1]. Use alloc_page()
instead, as commit f97509aff515 ("libceph: use alloc_page() in
ceph_alloc_page_vector()") did for page vectors.

This also fixes how the pages are accounted with
CONFIG_MEM_ALLOC_PROFILING. __page_cache_alloc() is an inline function
in pagemap.h that allocates through the alloc_hooks() macro
filemap_alloc_folio(), so the allocation tag belongs to the line in the
header, and the two call sites in pagelist.c share it. /proc/allocinfo
with five pagelist pages allocated:

     20480        5 include/linux/pagemap.h:664 func:__page_cache_alloc

and with this patch:

     12288        3 net/ceph/pagelist.c:110 func:ceph_pagelist_reserve
      8192        2 net/ceph/pagelist.c:59 func:ceph_pagelist_addpage

The numbers are from x86_64 defconfig with CEPH_LIB and
MEM_ALLOC_PROFILING, booted in QEMU, and a small test module that
reserves three pages on one pagelist, appends 6144 bytes to another,
reads them back and releases both. Not tested against a Ceph cluster.

Fixes: b951aaff5035 ("mm: enable page allocation tagging")
Link: https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu [1]
Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 net/ceph/pagelist.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ceph/pagelist.c b/net/ceph/pagelist.c
index 40847d873cff..f848dfcf60cc 100644
--- a/net/ceph/pagelist.c
+++ b/net/ceph/pagelist.c
@@ -56,7 +56,7 @@ static int ceph_pagelist_addpage(struct ceph_pagelist *pl)
 	struct page *page;
 
 	if (!pl->num_pages_free) {
-		page = __page_cache_alloc(GFP_NOFS);
+		page = alloc_page(GFP_NOFS);
 	} else {
 		page = list_first_entry(&pl->free_list, struct page, lru);
 		list_del(&page->lru);
@@ -107,7 +107,7 @@ int ceph_pagelist_reserve(struct ceph_pagelist *pl, size_t space)
 	space = (space + PAGE_SIZE - 1) >> PAGE_SHIFT;   /* conv to num pages */
 
 	while (space > pl->num_pages_free) {
-		struct page *page = __page_cache_alloc(GFP_NOFS);
+		struct page *page = alloc_page(GFP_NOFS);
 		if (!page)
 			return -ENOMEM;
 		list_add_tail(&page->lru, &pl->free_list);
-- 
2.53.0

