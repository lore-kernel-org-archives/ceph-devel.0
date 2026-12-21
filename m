Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859197;
	b=0hImfm/p4wOzzSC6zqYCiXvcYc5i8D+PPmwXcvvel8d2debkE2A1VMTAZST4D/8eqJ2P
	 UmxIyzX2B5+7lnihNsCh4uJtEZv7bPVclXxa7Txt2kxeyKoFS7USqK9OCymd1slvxBUD0
	 t9uFZEMtJwgZqK+0OBPeVEkMBjKw/bTamtcS00FfgmpePZSI9wQht5lhg9jhE26q92kzt
	 7WNJotw/eWN1+7jqYiXlNULpi7bSyIcal+Zc811R9HTkREuU8sWnvzcps8V+jlr2IJZrc
	 kI41fOzJZ//sBVixEP1yZlqT+PqkbRqyNQrvu9daRWiAd7smyedfR1sQDxFsypnefnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=viMjXfeEi4Mpe5Z2TTnC5VgKAYOhOKpe+08hyHFTIlc=;
	b=ejswpOoQZKveWHGnflFJwldYkJwb7wrbjvI8GvFq4/g86n28ZgZwBr5FyjROgx4h4FTQ
	 vPJGGnz6WxO9gpPiXDVsROgogO9W4GLGig2wtjvwzHxRdBDtg59fhz2rEjl7rrkv85j8X
	 Tf0vDd9eu9dofddsGPHjnWNHyViOnEK8sVRa0TV1XAFbNNWts9uE2a9gZvPNHZvJRiL0g
	 iuFWSw3Zlus8EL3Twb6C5D+kWj4rzPc6QqF12Q4h4HHhxo8M8GOXJhiG7THsTJiq8FSQb
	 odogxE+9kNi/FUdZU4YQ7MocCBV0ikPy7G4mrr3yeO5jH1sdeKtIGK4BzdQ3SfFixYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=K3PpEVUZ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714ED606A698
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714ED606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=K3PpEVUZ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso12819765e9.3
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797859196; x=1798463996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viMjXfeEi4Mpe5Z2TTnC5VgKAYOhOKpe+08hyHFTIlc=;
        b=K3PpEVUZdDbzRkAO5SQfzdlTFGaGEmeWdWBUUWUG4Kq9H66M8qWWNYlgamWuVsrlyj
         czVxQJRK8EIcP7si8WdnnHxozK7YuBbExEybdM8kdyDjjBqhSNzk462xb6SunR/l+2Je
         PxKsZQ1cgiza0a332O3TNjfZok1k3WZ7wCZ0bB0Y6uiahG6FiVf3ERwy/x3yzTEKukS0
         myd/CnPMgfhDgRpea74CNzMgf2l+M4GFKyQUiWqTJXRoYt3MO4hSmJGZPu9kUl9RBqJh
         8nGDCm7BwE9L6g9qdJLPPAqJZm++2giHRX72sqcqoLcEbsGhEXiPTo5QAK/RmxKasb32
         uO1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859196; x=1798463996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=viMjXfeEi4Mpe5Z2TTnC5VgKAYOhOKpe+08hyHFTIlc=;
        b=bZh99+ZUgZud6woIbMm/28U6koth6h3FuETM4JyGZpILlBAWqyKnS25JKfnVGVMPTo
         qgcrLg8ZjB1ZIb5c0LZgzU3ezOOPRXQqPtZSKJVXzJbA6NtNaZvDSL6Au34cqdivrUtq
         A6Br1g7y8hh+NxHo+oZLKuEcKoLjNhFw281wikK0g1C2n3RgSsQsjg2iApNdRYNmz/yW
         8r7/j1b47RsOi+m+Oi+2Wghgu2y3lgcBEwb5l6FE6DEsGoXp3y4Bfwkn6tn/KLERkis8
         ApUYwFD/zUCZEh65KY9bcH5HWbZ/yt1Fduzfs8PLgcpfLSw2HOR8hGpcfBafi2WmdFYw
         10tA==
X-Forwarded-Encrypted: i=1; AL+hErHn2BCZDRRLl+XSRx0qPioryGGR4KqErkUQgRJ3nx1ZlFbRZ/rXzajihMs0eapRSlx6FclqXNPn9zsN@vger.kernel.org
X-Gm-Message-State: AB4q+uG5GgzREbawUDyz5LLkD2lhnCij6R1E+KuFpegjRaSWg6D08eQz
	RlvcVm0mRMBPZfNHsLp5SZxLNCu2iRI1tkWL6gEiFn2dnVxIUC1KJTAAzwISUkPuBWs=
X-Gm-Gg: AZFdTZeaJivJfmDEUEvSXYdQaqa+KcyYfSNcguRKIwd+/RmkjM1qn/CFpxYZWcGZb4X
	bnlpAv4+zRFOvBlovykQgKqTg86XwYYflSZ2I8CdhL7M1LaGUiQzMx6RihMXBmJkPZbE/oJpxge
	UTtZgmbNPgWXNoPG0DrPdlL9TA2q+3oN/xDf8t/7/uw7Py3BtkOPYpMpFhFjYEIxtk/uvEQo6V+
	dEGryf1Rrn9x+kGPBfUb36juvPR9uobKCIsDeZ5Eir8wEcSJUOoluhb2u478X2BhAxXhl9gs6lE
	hjPZXWg0JYwE2+DqXkp0Br2Anm1k948pNxqsnZd3YdmEJjlN6nzeZkbYHVuh1zHHZW1+5lSMZ3E
	RrjlwnLuu7bVcfOxtpQG10dox2Ss/vvO3JB/7SkCwfNgjLc0LY7RksHWvl9XhPSwvzFC6tICkw9
	P1hhdecGH1NS8NBAFA4qfKnQZjH6Hrzj8Qy4M+P7DJLa8Zc/P2JamQ5RopGOu0D0Dfp9LTnIPvV
	bFRyqhC4OjuCrl49FRWSd7Iash05z8aGKh+7UynuGJVq2oQNRWAftX6KcZeK1vHlUYvsX4aZR7x
	aRHBoo4vGnBwXzTWgM26SBsJRlO5I12zEQDsOFQfZB++izmF9ogwi6CO8iPIsxRMrrgFbJ8LnUb
	C8aXzKQ4SRiv4OkDtEjRCs4LI6Le6NWTldPl0v3u63oPpDu/4Fjc=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdc114f501mr64385255e9.4.1797859195845;
        Mon, 21 Dec 2026 05:19:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm203804935e9.9.2026.12.21.05.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2 4/4] ceph: do not fill fscache for RWF_DONTCACHE writeback
Date: Mon, 21 Dec 2026 14:19:50 +0100
Message-ID: <20261221131950.787808-4-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221131950.787808-1-max.kellermann@ionos.com>
References: <20261221131950.787808-1-max.kellermann@ionos.com>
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

Buffered RWF_DONTCACHE writes still go through the usual Ceph
writeback path, which mirrors the written data into fscache.  The data
is dropped from the page cache, but we still spend local I/O and local
cache space to retain a copy in fscache.  And while that cache write is
in flight, PG_private_2 is set on the folio, which makes
folio_end_dropbehind() fail to drop it.

The DONTCACHE documentation is only about the page cache and the
intent is to avoid caching data that will not be needed again soon.
Skipping fscache writes during Ceph writeback on such folios follows
the same spirit: commit the write to permanent storage, but otherwise
get it out of the way quickly.

Use folio_test_dropbehind() to treat such folios as non-cacheable for
the purposes of Ceph's write-side fscache population.  The writepages
path can batch together folios with different cacheability, so track
cacheable subranges separately and only submit fscache writes for
contiguous non-dropbehind spans.  As the cache would keep its old copy
of the skipped data, invalidate it.

Normal buffered writeback is unchanged.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- send together with the RWF_DONTCACHE patches, and drop the note
  about them
- invalidate the cache after skipping a dropbehind folio, which would
  otherwise leave its old copy of the data in the cache
- rebased onto the folio-based writeback in ceph/testing
---
 fs/ceph/addr.c | 43 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 987f8e6f0999..a6bbd14bac67 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -916,6 +916,21 @@ static inline void ceph_fscache_write_to_cache(struct inode *inode, u64 off, u64
 }
 #endif /* CONFIG_CEPH_FSCACHE */
 
+static inline bool ceph_folio_is_cacheable(const struct folio *folio, bool caching)
+{
+	/* Dropbehind writeback should not populate the local fscache. */
+	return caching && !folio_test_dropbehind(folio);
+}
+
+static inline void ceph_flush_fscache_write(struct inode *inode, u64 off, u64 *len)
+{
+	if (!*len)
+		return;
+
+	ceph_fscache_write_to_cache(inode, off, *len, true);
+	*len = 0;
+}
+
 struct ceph_writeback_ctl
 {
 	loff_t i_size;
@@ -1071,7 +1086,7 @@ static int write_folio_nounlock(struct folio *folio,
 	struct ceph_writeback_ctl ceph_wbc;
 	struct ceph_osd_client *osdc = &fsc->client->osdc;
 	struct ceph_osd_request *req;
-	bool caching = ceph_is_cache_enabled(inode);
+	bool caching = ceph_folio_is_cacheable(folio, ceph_is_cache_enabled(inode));
 	struct page *bounce_page = NULL;
 	u32 alloc_hint_flags = READ_ONCE(fsc->mount_options->alloc_hint_flags);
 
@@ -1159,6 +1174,9 @@ static int write_folio_nounlock(struct folio *folio,
 	if (caching)
 		ceph_folio_start_fscache(folio);
 	ceph_fscache_write_to_cache(inode, page_off, len, caching);
+	/* the cache would keep its old copy of a dropbehind folio */
+	if (!caching && ceph_is_cache_enabled(inode))
+		ceph_fscache_invalidate(inode, false);
 
 	if (IS_ENCRYPTED(inode)) {
 		bounce_page = fscrypt_encrypt_pagecache_blocks(folio,
@@ -1876,6 +1894,8 @@ int ceph_submit_write(struct address_space *mapping,
 	u64 offset, start, end, last_len = 0;
 	u64 len;
 	unsigned int i, align;
+	u64 cache_offset, cache_len;
+	bool cache_skipped;
 
 new_request:
 	folio = ceph_fscrypt_pagecache_folio(page_folio(ceph_wbc->pages[0]));
@@ -1885,6 +1905,9 @@ int ceph_submit_write(struct address_space *mapping,
 	hint_ops = alloc_hint_flags ? 1 : 0;
 	write_ops = min_t(unsigned int, ceph_wbc->num_ops,
 			  CEPH_OSD_MAX_OPS - hint_ops);
+	cache_offset = 0;
+	cache_len = 0;
+	cache_skipped = false;
 
 	req = ceph_osdc_new_request(&fsc->client->osdc,
 				    &ci->i_layout, vino,
@@ -1958,9 +1981,11 @@ int ceph_submit_write(struct address_space *mapping,
 	align = offset_in_page(offset);
 	for (i = 0; i < ceph_wbc->locked_pages; i++) {
 		u64 cur_offset;
+		bool cache_page;
 
 		folio = ceph_fscrypt_pagecache_folio(page_folio(ceph_wbc->pages[i]));
 		ceph_folio_write_range(folio, &cur_offset, &end);
+		cache_page = ceph_folio_is_cacheable(folio, caching);
 
 		/*
 		 * Discontinuity in page range? Ceph can handle that by just passing
@@ -1972,7 +1997,7 @@ int ceph_submit_write(struct address_space *mapping,
 				break;
 
 			/* Kick off an fscache write with what we have so far. */
-			ceph_fscache_write_to_cache(inode, offset, len, caching);
+			ceph_flush_fscache_write(inode, cache_offset, &cache_len);
 
 			/* Start a new extent */
 			osd_req_op_extent_dup_last(req, ceph_wbc->op_idx,
@@ -1996,14 +2021,24 @@ int ceph_submit_write(struct address_space *mapping,
 
 		folio_start_writeback(folio);
 
-		if (caching)
+		if (cache_page) {
+			if (!cache_len)
+				cache_offset = cur_offset;
 			ceph_folio_start_fscache(folio);
+			cache_len += end - cur_offset;
+		} else {
+			ceph_flush_fscache_write(inode, cache_offset, &cache_len);
+			cache_skipped = caching;
+		}
 
 		last_len = end - cur_offset;
 		len += last_len;
 	}
 
-	ceph_fscache_write_to_cache(inode, offset, len, caching);
+	ceph_flush_fscache_write(inode, cache_offset, &cache_len);
+	/* the cache would keep its old copy of the dropbehind folios */
+	if (cache_skipped)
+		ceph_fscache_invalidate(inode, false);
 
 	if (ceph_wbc->size_stable) {
 		len = min(len, ceph_wbc->i_size - offset);
-- 
2.53.0

