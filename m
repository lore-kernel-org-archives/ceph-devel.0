Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687635;
	b=CbtX2TqCMPeQ4A7D7AcSFpTJ9HLB+lvTu7/R/9VKTdHkJUkhxJ7mIg72K6UWptBenhZR
	 rRGA07/SDtiB/qWD3prA7kdxAY7yuFIaiN/QfA86Y68jW9j6A8ubjglbmzbDGlZ6Z7Xqu
	 FXU+mK1KrE/xlW8c2wvCTGnBhIaPJ87O5I55CCR3NHBp1jY4bgMd0Gx3CPbtaRThMue/J
	 uICAWg9j1I5PQHVZvGQUjjIu/IUUmz/b2K5YmIpZjvhNC+yjb6zcBFkMYk5ESC3hjinZ6
	 hWSbU5VEQH/Nk2HTEyojUWov/7C4qiz1QA4OyDW3Aife0do8hh/hdm72cIGLGFPyQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RfY1Y3+0K/+HEG4IU6BrqvLsPqgw5ElCEZaaUSM05cE=;
	b=2bztdASfWTPMuFBnNzy1aUr6UQJ0816sHdtrM2tgXRRPkRGvTPPTQW105hO13u7pwAuC
	 K7Xv8W1IQc4mHtN0d8Toc7CwETBvV81AZMg1i/rwizrCQYbZqFAoKgWXKMAV6GXT12nn5
	 6sBG+vo4WnWNs3IF/4NcZFvpRYdkuIlk9J9K2KYTciFpcZdiOBuW9SGhNPYMMFNdBx3C2
	 hqASsjRqF8uMUUxqVkMSGUSL+ZbjbtiNvTHV7oEuRTvGALXkCb36ETt0/bdvI5vV2T5bR
	 8Czc/b5PC9zM+D7inBtBUTzs4BkU4pb1tSXdTuwJmIgs7yNCyZ+OUDRNRCzzVMpdc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVNtSdHZ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9AE606A339
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9AE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVNtSdHZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47a869962so12080195ad.3
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687635; x=1798292435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfY1Y3+0K/+HEG4IU6BrqvLsPqgw5ElCEZaaUSM05cE=;
        b=vVNtSdHZR6iUvOdO2nSiNsx9EmP/xRkzFn0ozyi2UxcNKeixXtubpG5Too9/vQyDkk
         J+KWI7Cgpw+jQxXbIIleEb7/LbssAOi4DmSwseFlZeoRqplaDOLK+fOCHHTCnJV68vMk
         DEIatmowv9wE0YYX2s6idhB3aUFjuIYkl5IvD7gBU6r+p5sX4Pzg9D7XAX3wEEvx1OWQ
         LHigUYeph1So+d4Bw+kmcPHAM3mWU4iTtvqZnyIiJ3MCn2ep4iu408jNysL7/9XfvC9U
         p0DpE1k7NBJB16gXJ+XsHd2GL6i2Ek0vhm3ckJ0GWEsPPQxBDBLW91aoz5M9OHh/3sei
         yTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687635; x=1798292435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfY1Y3+0K/+HEG4IU6BrqvLsPqgw5ElCEZaaUSM05cE=;
        b=ZL8W/td9fjqd9a5p1c2yOIgSvPh2d4houiw3oDBJ+q384irSp8lV13QqHZMroZixZx
         mkr3nSSk+5Jei3MuahkW0dQEDGc5b0ID3Fea0thvfjzsvT+I9UuYA9JYb/xii4kNCP9G
         gPRH6T8ZfuL0xVEf4Fj1vNxaiPnWFULWx6COhi/c+pU0BGs4pyyMPCumsvhg8e6XppMw
         t0NZ0aJAOlHed0uNCBt75qC7BpZUDzlGfZEuy+HlMjtwEroegtKsGx0MAwZmmKO3yqZa
         2Tki9Zzkzc5h+u38YgAV4i2QSVDU0LBOMayk3yjrnMdJs1XSiJT/DdSIASv81LdTzw6g
         lbOQ==
X-Forwarded-Encrypted: i=1; AL+hErF1htPJ865ha1oiMTDrh9YTOar3qIsR6QxeUhh/IWeYU33BBfSbmM7QQbud5DDqq7dq/sy1tmcVqAwl@vger.kernel.org
X-Gm-Message-State: AB4q+uH/9yS/bRyGk9aoHrxX34H/KvkyzxxmM+EGs0jvGEgI5zVlgJ/S
	g7mT8o4SW14NTKRCl77DF+EgIaT3o7fZ9BUB1Q2RPzLCNkKkBP7l/eC9cgfboU5E
X-Gm-Gg: AZFdTZfEs4syQyTWheN45AgXPlJpw+fxpp2xLlwsWr+1hWndK8wzlehUnCfLMQ7yo0X
	Gx1xY+0iSZcWSCFSSdJ6g3MnBvOBSu4MTiyHa+YWq0U0g5sAtxTRxE75QQI2UGE4aH0MG/x3iQh
	Rw3QeFxEuGLRF55pSI6WaJOEjQbk3AHXDKgPZMq3pWdxWyjGZy/+nWozY876IdLw0CQfFmlNKFV
	dFgu9/hG/ZkgqBkILyeVUw2eD2kMevZAi+p7MyhQu1KehfwKAK9ZRqgmU9jl16404d77sRd09n4
	38WoiG53r1jm+YBNqS1GSh0m9lNTVlpcglDUvnM/k2V6YdChl+5aHDQQ9UHhqyLjqvUq1z7i2Zt
	KMpe36qcIyHj/kTKyCfWvkuMeMF8quzTyJ7FRang6nBlH41lMGTF7uei99ixIg7v0fXZS6uT+3Y
	pJSrqEkkkHwDiASgqeBNnc/qFTbm/WtcbeyNUx/x6Q8pUcvj5JTkkJlLwC1WwHyi6o8kZ2SKYq2
	G3Q1zo6DX4Q1JcEY5cVZ5kPd7W5JdhK60N2ZlSiPZx9G2J1bW/ee3tWKCmgVWqSoTZJvscROkS9
	6i5tZU5CqgFw7VXFvchvvWYMSZLXJgb+tTXcQLt/EsBTIyJ4NjtTAXAWReATBi9tEXYEkHCCu6p
	ZrJN92tvNku4Pj2rwUDDV
X-Received: by 2002:a17:902:e54e:b0:2f5:33b1:95d7 with SMTP id d9443c01a7336-2f58ccbfe2amr17519695ad.41.1797687634504;
        Sat, 19 Dec 2026 05:40:34 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212433sm11760475ad.15.2026.12.19.05.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:34 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] ceph: restart cap flush walk after relocking in __kick_flushing_caps()
Date: Sat, 19 Dec 2026 21:40:26 +0800
Message-ID: <20261219134027.3862820-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219134027.3862820-1-zong.carry@gmail.com>
References: <20261219134027.3862820-1-zong.carry@gmail.com>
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

Commit 7af4c4f01305 ("ceph: fix UAF in __kick_flushing_caps() on cf
entry freed during unlock") saved next = list_next_entry(cf, i_list)
before dropping ci->i_ceph_lock so that freeing the current entry @cf
during the unlock window would not break list advancement.

However, handle_cap_flush_ack() detaches and frees every non-capsnap
entry on ci->i_cap_flush_list whose tid <= flush_tid, and
handle_cap_flushsnap_ack() detaches and puts capsnap entries.  Three
callers of __kick_flushing_caps() (ceph_check_caps(), try_flush_caps(),
and ceph_flush_snaps()) do not hold session->s_mutex, so a FLUSH_ACK
or FLUSHSNAP_ACK arriving on the messenger worker while
__kick_flushing_caps() has dropped ci->i_ceph_lock can free @next as
well as @cf.  When __kick_flushing_caps() retakes ci->i_ceph_lock and
sets cf = next, it dereferences freed memory (or walks onto
handle_cap_flush_ack()'s on-stack to_remove list, or spins if a
still-referenced capsnap was self-unlinked by list_del_init()).

Found with AI-assisted code review and reproduced against an unpatched
v7.4-rc5+ (d14d00a5fea1, KASAN) with a proxy that delays MDS flush
replies across a reconnect:

  BUG: KASAN: slab-use-after-free in __kick_flushing_caps.isra.0+0xb99/0xee0
  ...
  Call Trace:
   __kick_flushing_caps.isra.0+0xb99/0xee0
   try_flush_caps+0x32d/0x6d0
   ceph_fsync+0x407/0x19b0
   do_fsync+0xbf/0x220
  ...
  Freed by task 10:
   kmem_cache_free+0x228/0x530
   ceph_handle_caps+0x5064/0x7360
   mds_dispatch+0xac6/0x8930
   ceph_con_process_message+0x21c/0x690

Do not cache @next across the unlock.  After reacquiring
ci->i_ceph_lock, restart from list_first_entry(&ci->i_cap_flush_list,
...); the existing first_tid check skips entries that were already
sent, and the while condition exits if the list is now empty.

Compile-tested on ceph-client testing (52117d176e39) with KASAN and
-Werror.

An AI assistant was used to help draft this patch and changelog.

Fixes: 7af4c4f01305 ("ceph: fix UAF in __kick_flushing_caps() on cf entry freed during unlock")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/caps.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..6fbe7ed4d201 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2803,8 +2803,6 @@ static void __kick_flushing_caps(struct ceph_mds_client *mdsc,
 
 	cf = list_first_entry(&ci->i_cap_flush_list, struct ceph_cap_flush, i_list);
 	while (&cf->i_list != &ci->i_cap_flush_list) {
-		struct ceph_cap_flush *next;
-
 		if (cf->tid < first_tid) {
 			cf = list_next_entry(cf, i_list);
 			continue;
@@ -2818,7 +2816,6 @@ static void __kick_flushing_caps(struct ceph_mds_client *mdsc,
 		}
 
 		first_tid = cf->tid + 1;
-		next = list_next_entry(cf, i_list);
 
 		if (!cf->is_capsnap) {
 			struct cap_msg_args arg;
@@ -2859,7 +2856,14 @@ static void __kick_flushing_caps(struct ceph_mds_client *mdsc,
 		}
 
 		spin_lock(&ci->i_ceph_lock);
-		cf = next;
+		/*
+		 * A flush ack handled while i_ceph_lock was dropped frees every
+		 * cap_flush up to the acked tid, which may include the entry
+		 * after @cf.  Start over from the head; first_tid skips the
+		 * entries already sent.
+		 */
+		cf = list_first_entry(&ci->i_cap_flush_list,
+				      struct ceph_cap_flush, i_list);
 	}
 }
 
-- 
2.49.0

