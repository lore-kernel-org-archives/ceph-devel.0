Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687650;
	b=0Y2Pg7U+NPLktN+/KBpBI/G4z2eOnXpVejZ5hKOQM6Iz0VNGBNXeC2s9uU5dq5FXXSIU
	 nKNEvLEszpUFl9q6QFnF7HxmAg3qmyh1wEMHVkAujItKeGVX3PrtXqNWhiIBrmOOcIeW2
	 3aijvgrWO0+aj1S/o2dokyS9XG8vPgjMS3v87XLYdLGUdA6Zz3bnDgPifryZGHxUPV/yA
	 kBPkd26sCfN3NEXrwOxK4vtJMgJbi4dmegU6x2KphGkzVEm22pTouezbf/+nGsTqqedRs
	 U9YSQyMph3IoL5nVIsYZeroV+nFxtHICAgkIR7a17t7ssWJzkN5gCm2IbymT6ZPTYHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1tLHQTnni3ygAEdpeY9aSM0PcSMCfmg5sE/xavSOSCg=;
	b=hu5Up/8HHHZ8EppNvIDGvWm9iDaVjUDwQzIcuUKs8tzEOZ/ATDUQ2GI0V9sHzJOdivSc
	 +N0ffSjvIxaFo66DfLNrxfs1A+Kv3fGrELd8K8OEYPiKFZu9HumiAY4dT9So6+FG4jPEk
	 TGMlYMZ6Eo6dZ+6voVCC6MbkCEkP8T9iRj4AptgUQ9RU2XTCzZABsbEOQVsPktYv3GFhX
	 UUDYW96GLsmfA6swBDRD5gjj9ML/JCLZYXqbTSO/c+jtT7YzYrVR/ejjbsFSOrrp76UsS
	 PArZLrv75Sk0g5Z/ihtCBRRAZPUYROo66DnRnLpK+BWWR0CqsRNwQWY0mG3zU5eyhiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdK4IMFU;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D197606A32F
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 13:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D197606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdK4IMFU
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so1226108b3a.2
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 05:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687649; x=1798292449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tLHQTnni3ygAEdpeY9aSM0PcSMCfmg5sE/xavSOSCg=;
        b=vdK4IMFUrnnJ5OH0cghxhZwet9dwUYyCnfBIcWbio+YRxhQTHc4oySZD4cNyR2AkLj
         PWpdA7GBMFAfocfc+lkK991pm9mGJ7y6HEOJhFlF0Ia4IF/U4i9dS2aY4kBmUvsDmr4i
         KZAydRU/NVYjBZQknWKzGu8TVwFCL3qGALzGO7ivuWMx8E/wD01DI0OyOS7/XKHH7DGQ
         LV+6EN3w04MPBAKefOsgilW6V+OqEII9FJ0kR/oIve/dGhB2T4EfCJm8eu+6QGvJhxvp
         KIAyRTA5nChRjRdX9Guncuhf6FuHLkALDIA6TJV6RkwCeh9zfF6wpTJc8UWMaV+7qA7B
         lWxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687649; x=1798292449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tLHQTnni3ygAEdpeY9aSM0PcSMCfmg5sE/xavSOSCg=;
        b=HWBIqYk15nUmBk33OJaMwKIsnmY2/4MEcfByIlKmAtupt3Xsw076Vb/XgI6qbyjt8e
         2fQG2aIklD82WbkqT4JFVEO5nDoAuI0IajT29q8OV4eNI9FLU0nv0/CaVRUnGB2yowiI
         eNAQpit95is8H/eS3zhStrVK7Nj1W9U3ZDlSn2WXtKhGfeSvhZDkZzw+ZT7FH3D12Rjx
         aT9d5TA8g9g3AfXHZ4DbEYJqX4gdhKw1ukeSQMkS9Mm/glSDqOm2C0997DBUtYpCCK1y
         tIUEZfXB9JrOFopUg0rHMhpIMZZr5iIcT0ze+mmfjti/Ax+jb4AJL2UVb/pgZA/q4gWl
         oiVg==
X-Forwarded-Encrypted: i=1; AL+hErFyula23LBJzsrCmomaTYbvA0xUkJixC+7j9TjdimdSFycamjL/NrTU4GvLrIwFQGucZ4lrCDauuyiL@vger.kernel.org
X-Gm-Message-State: AB4q+uHqy1tz37mxOsOgFVPeCofXF/pufE9/Czy92x67O3+zXX2bjNJz
	nRCDkToaKcv37HmxEjKl2jR0WzRtWbGr4TLLIue3Wx9RA9HyrfcfmlWU
X-Gm-Gg: AZFdTZeN52kjxk5wozo8M+j92A6NnUjdfw4tUhEWB+++7HdmCHFqnV9vhZ+cYXkGa5B
	fgjcCx1VgPA0No4MFUnTmtC8RCdq8uGh+Zn/hOz+U9kFu3kKxSFvJlgZZSzOtzfiKOO6sqUXjYk
	JtQ90sD5hUSOh6zHgb0svj/8pkl5lDMMRhpp3mOwLZBi7Ll5RKp1DIXVoOJzEDTn6SZRAobjUmD
	uzacu3BkRSzBgefKk0irhNL5HndKLwRATQwynQTrBxLNJCxNDsbBib/pRjj8Nwn+hFVMDdhxlK7
	E/E9XDnyfti3lZLvF4GK2kbA9V7EAB0Gh7RXYeTsrAaSahHO0XKUdJF/tzwnRQGF2xjvhKz4l7W
	RcOpZJPbLfQa6T9xwuHKP1bpE3VS+HUC97d/7FEaFaAT7sLfuv85B2HqgpIiTBCn0AcP+dfZUfw
	pRemp3sewlw7DMeygrXkfesT/FAVfH2kYGYSwpTcoiS9D8LYl/V6/Y5+wYsygJolFo9MRm0J7Zd
	/oZS9AEMrS8TlDCbdvLTBWL+O6CMiPn0+KsmyHbDugxhf+t4SWyEhpuOKjg5FPZUt3Zasb7fmVC
	FU2uK7GXFz/A/u3TqNgLHnnBuz/ehmjjoZ9UlE8kDoleoo/ob0MApFE0Ba5o5/uEEWLNY/a3NuJ
	1DB5Z89+clwPyatw7lpcf
X-Received: by 2002:a05:6a00:174c:b0:8e1:40a4:f0f2 with SMTP id d2e1a72fcca58-8f2460bd88bmr1233033b3a.22.1797687649252;
        Sat, 19 Dec 2026 05:40:49 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm1352031b3a.25.2026.12.19.05.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:40:48 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: Re: [PATCH 0/4] ceph: writeback and page cache fixes
Date: Sat, 19 Dec 2026 21:40:45 +0800
Message-ID: <20261219134045.3863533-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
References: <20261219-ceph-writeback-fixes-v1-0-8acecdbadf26@clyso.com>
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

Hi Xiubo,

Regarding the "Not fixed here" note on DMA-pinned folios during
writeback: the same window (a synchronous O_DIRECT read into a
MAP_SHARED CephFS mapping racing with writeback) can also hit
BUG_ON(!ci->i_head_snapc) in ceph_dirty_folio() while holding
ci->i_ceph_lock.

Agreed that keeping the folio cached after Fc is lost would stall
revokes.  Below is a minimal patch that avoids the BUG_ON() by
dropping the lock, warning, and recording -EIO on the mapping instead.
Would you prefer to fold something like this into your series or take
it as a separate patch?

Best regards,
Zong Cao

-- >8 --
Subject: [PATCH] ceph: don't BUG in ceph_dirty_folio() without a head snap
 context

When an O_DIRECT read into a MAP_SHARED CephFS mapping races with
writeback (fsync/msync), writepages_finish() can complete writeback
and drop the last wrbuffer reference and ci->i_head_snapc while the
folio is still DMA-pinned.  When the direct read finishes,
put_bvecs() -> folio_mark_dirty_lock() enters ceph_dirty_folio() with
no pending capsnap and ci->i_head_snapc == NULL, hitting
BUG_ON(!ci->i_head_snapc) while holding ci->i_ceph_lock.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) with
concurrent O_DIRECT pread() into a MAP_SHARED CephFS buffer and
msync()/fsync():

  kernel BUG at fs/ceph/addr.c:110!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:ceph_dirty_folio+0x429/0x4e0
  Call Trace:
   folio_mark_dirty+0xc9/0x190
   folio_mark_dirty_lock+0x51/0x80
   put_bvecs+0x133/0x1b0
   ceph_direct_read_write+0x1af1/0x2770

Instead of calling BUG_ON(), drop ci->i_ceph_lock, log a rate-limited
warning, record -EIO on the mapping, and return false.  Move
atomic64_inc(&mdsc->dirty_folios) below the snap context check so the
early exit does not perturb dirty_folios or delay umount.  Nothing can
write this folio back once the caps are gone, so the data is lost
either way; this reports the error instead of crashing.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1): in 100
runs the race was hit three times, each logging the new warning
instead of hitting BUG_ON(), and the filesystem unmounted normally
afterwards; compile-tested on ceph-client testing (52117d176e39) with
KASAN and -Werror.

An AI assistant was used to help draft this patch and changelog.

Fixes: 5dda377cf0a6 ("ceph: set i_head_snapc when getting CEPH_CAP_FILE_WR reference")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/addr.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..150e392174c5 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -255,8 +255,6 @@ static bool ceph_dirty_folio(struct address_space *mapping, struct folio *folio)
 		return false;
 	}
 
-	atomic64_inc(&mdsc->dirty_folios);
-
 	ci = ceph_inode(inode);
 
 	/* dirty the head */
@@ -268,11 +266,22 @@ static bool ceph_dirty_folio(struct address_space *mapping, struct folio *folio)
 						ci_item);
 		snapc = ceph_get_snap_context(capsnap->context);
 		capsnap->dirty_pages++;
-	} else {
-		BUG_ON(!ci->i_head_snapc);
+	} else if (ci->i_head_snapc) {
 		snapc = ceph_get_snap_context(ci->i_head_snapc);
 		++ci->i_wrbuffer_ref_head;
+	} else {
+		/*
+		 * A DMA-pinned folio can be redirtied after writeback dropped
+		 * the last cap reference.  It can't be written back; report it.
+		 */
+		spin_unlock(&ci->i_ceph_lock);
+		pr_warn_ratelimited_client(cl,
+					   "%llx.%llx idx %lu dirtied without a snap context, dropping\n",
+					   ceph_vinop(inode), folio->index);
+		mapping_set_error(mapping, -EIO);
+		return false;
 	}
+	atomic64_inc(&mdsc->dirty_folios);
 	if (ci->i_wrbuffer_ref == 0)
 		ihold(inode);
 	++ci->i_wrbuffer_ref;

base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
-- 
2.49.0

