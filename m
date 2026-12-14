Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221982;
	b=oxp+befTJljpkkBSpVi8OkFgeoPn9J6XYfjrJfT97fdBYHt9CJI25/KRcQ4BlQwwTlbN
	 nws8Z6VaLRBBC81v+RBdX29drkFQeHB2LzxfS1ioXKUq8Biy627fkrpQ8p267JDRyq06c
	 73QMYN90rqSgHHZllFOGNRK3YTSU+3KCLnyuLkRIhzdTc7BH7ZhtpiKceh7JfkDMdj6Hl
	 hvudWaIPz7rElu3DcBH3AXxPFdqNZKP1LN7phkc97e4CirFfxlDOp87G1tO+1HdowHjSv
	 EIxnR6CQExNWv5rPggl/AMJh/kqdnveUS4G+9odJ6YsHXdDHU7gKKQqFVSPGVuxwv4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
	b=cAKugbty/w5/B2M9pjm6Lt4GHQ99ZZSI+6YUvZlADM5pZxodQYzB7aOoYf7lA6lQVR3W
	 3tMKHcU0ONWz/bbmI8kW7R9bIV6PDD4Xi8blH61F2MLkYU+pWIpNCvZTBfJ070VI9jg4a
	 u5jA0YaG/aHzsqmDCU+uQWzNT+M5UKIDouhri/r/kEIk3Nm6kVczmJMTSn5j6jRoLCcaF
	 qiUuaDhRG8qGz0Ha19nglROyoO09jI0VqSLmZeLTap822ZNOYclEzOeqea+ZafXlMWfwO
	 mur6z9QxlcxT/bV9/KdeTgpTI9yJubSo9Kceq02HSIcKAWT59TVocbWgzOLQNcKdaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMTbTWnE;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41F2606A339
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41F2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMTbTWnE
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04bea9a93so26582045ad.3
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221981; x=1797826781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=XMTbTWnELY4gtiJ0AmC7XSEyo/SgBZjM/XTb1EMbx3h0POvZ9jBWJRV5C0wm4yLnPc
         pK9P8jfF82HJtqppUW+uP7hd6zgKSpmuT9Im8L8LFfpddYe8klT9wd0XRPjPiTX4mDFK
         hJTKUySMDNUlplcGTM2nfp6Epw1/yY2HZRWO0JJWgvjvtxr9TzbFV7RRrnokSzZBLzXJ
         XdtJp5Rexd1V+UxxApOPCWC5/L6Gp7vZEjXvjqPRdL8oBGozzrfZ5Asp174lvTtxI9E2
         9bipV5fc2MPxdXLAeKOLLntTPZ4jwripusCLXNTqA+69hSq/iX+ZcvY/u5VcgGKXmlae
         JU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221981; x=1797826781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=dAMNmE5BxnNcFHQBGnPk8+nti5hrzffYUWhDuSg+eoTTeBLJLcne14glsyJSHHxuDk
         JvbKyS+bW70pClLJeqisq6p4G/EFxhd6Y1AxRMPOT1owbk6IafB9U7MEEnfYAQE8bake
         sK09fUFUkifUINd2ifMy81g+YQU3DQ3eJF0hSlBCdt/viyTVYbZFrZx/Kv09Lilxx6Qh
         SB4cUmbydPkh26JCf/34ljOi6CTzzGanI7Uy1gQuATNshLMTAu141xltm0Z0PHJ3+gOX
         +8qLEICZgFrTOovwPVH4gMIK4yjhtZCsPRsWwkuMzrDG16r2vaA1apjkaZxia5aesxEB
         ugBQ==
X-Forwarded-Encrypted: i=1; AL+hErHyxusnlddZRu79Jpl58YECJxtPKHwrjUD8eol2fIcLuTRJVduYPxZjbUUEB4NvwKpbdGLXzfOnRzbr@vger.kernel.org
X-Gm-Message-State: APuU4Z+Nna2QYM72EzeE8k9dQbf3GTw+qv2P7GcQd/RDl6XfF2CNmdAW
	hBCy+OkjO5aETPE3FwHI4cA0PBr7dflkuKLcCqq/ioRcXWWO2SUY5Pk+
X-Gm-Gg: AZFdTZeVXpkIKu/+FjK04Eu9MP7cIrZ4/IgMEKknLmdadkGV79gAukxbTdeCaQRDqSe
	d1Yvu0VhM7E6oULwPxg+Zx66UMLpwgzrlKOpSJ8/zno8EUfbohZZ6beLcOJatVzmPu/KZSPXIre
	DyLMIEEUxU3hk08XNu9R1E3mXxmgZgYOpHzT5lGNdo/30f6h0tW30u3L5yqaip80kiuBb2ck76Y
	NyFKU34Hx8RD0e+wAWL7vf5Kqv9skjhqsMZjpGBgkqc6sP00DJdl6l5851+i8ErbHqdd7V6quOv
	9oUffV+jMJfVTHksIBgoXolRtRNFFMeytVbDD9qxtaOfm5cgnB6M6sHHSs+uopblusRMlY+Pa9k
	/SWwjcSQcD58xd1j+VqMPIk3sR0UCpKxRRkzIIybVlFLFViWKlp++9m6Hu+NxdlvKLFUQSUaL3u
	+eOC63aFVFNKNZDjJaDCd8cHHxQ047nV4v8mbn2jC4yS9U6wHffnw7GgA1HpAiR2t/6q0L/DPgz
	TOqQ7RxhTpFHV9SMBIBmR0G30ghgqCKHxf6HnZjuFPX6fk+xPxpwQ1FazmRKIdZp83+d+Xa806p
	8U/qPGGpNGZeHLDGRmYibDErcVeEFdcB9UIA1ppNb5as5ra6UKFW4x1gffciAdCnUOea+whJU42
	MyBxvONb8gsuunfGiGu9xSEQD0e//L4qjWiVX3UHRrqjftss51jZ1YHDkrPxS6hilLQ==
X-Received: by 2002:a17:902:c40f:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f4a93e8739mr40492985ad.20.1797221980929;
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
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
Subject: [PATCH 2/2] mm: remove __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:17 +0530
Message-ID: <20261214041917.2370-3-adityamerchant08@gmail.com>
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

The last two callers of __page_cache_alloc(), in net/ceph/pagelist.c,
now use alloc_page(). Remove the function.

page_cache_alloc() went the same way in commit 3f2ae4ebd53b ("mm:
remove page_cache_alloc()").

Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 include/linux/pagemap.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76c14ac9ae44 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -659,11 +659,6 @@ static inline struct folio *filemap_alloc_folio_noprof(gfp_t gfp, unsigned int o
 #define filemap_alloc_folio(...)				\
 	alloc_hooks(filemap_alloc_folio_noprof(__VA_ARGS__))
 
-static inline struct page *__page_cache_alloc(gfp_t gfp)
-{
-	return &filemap_alloc_folio(gfp, 0, NULL)->page;
-}
-
 static inline gfp_t readahead_gfp_mask(struct address_space *x)
 {
 	return mapping_gfp_mask(x) | __GFP_NORETRY | __GFP_NOWARN;
-- 
2.53.0

