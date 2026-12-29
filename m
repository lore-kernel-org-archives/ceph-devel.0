Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542919;
	b=fTSO53oRb2e6pip9IPyCr6E4+lFHm8hR1xkLfSSO5z/VfjoINmJVcgnGSHU/I6th0bkX
	 jdGK9lH14kU5UbZrb7QJZEpdfCHywTkQNLNuyqLGO0Wfm/jsRTlua01VZZxIjzFF1S38X
	 2LUIoRnvyBQ1qZYIaiQbNBbpnxzdxr3DqK9lEGtsab4STWMfo9JBiS5qMm5Zis513bkzU
	 UlZPXQYXX2nbEKhV70kLsKYXyvhnl6B5bjxhrx26Y9arqa7X22gJVtLCwRwTcoaDbqSsS
	 hcoZo5bNTUaaJZ/3ANA9o4IiyHmSH2C8MicN45DBMNs+ylZGab+pugbeByyq/2K7inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=U2qbccyYVqYKV/S59uNSO5vMKz1nV+38kGdZ37s4jQE=;
	b=rtEbPe7rCabGdZI/cO5FXsCIGM3HSTXi1Fvf/DIcHEyZddOAGYrc6YzkcsKfKD1MKCJA
	 ZTk9tvvOTiWCpCLunr9IJMQWU+rzNme2V23pjEcDAebSBxrdGsIwMy5ujx+dCB4vKPbBB
	 xnXu+7YbT1BaD3bDK9lPemHEM1AXDKphuFTMxjTOCFPnE+zJwG2VQCkjYlkFrvP3gRk2g
	 G7BqEjg6CJSTO/UTN8BjWtE+7hlt/DW5nMRH00Rxq6Vq0XpWUvmm3hasqZyHpbTdbkfU9
	 LCoP8H1p7z9A9gBMUBsTFsQ9lAcNyicd4k9P5XUPV5DvzUs9RnJfuuyT7DBCdcaxWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TCXW1WY2;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F213606A682
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 11:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F213606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=TCXW1WY2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so42603125e9.0
        for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 03:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798542917; x=1799147717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U2qbccyYVqYKV/S59uNSO5vMKz1nV+38kGdZ37s4jQE=;
        b=TCXW1WY2/iF1RbLrdss9Lyife8v7wWtezlTmGKxlOi8ummnjMdjCRyRQlp9gT15uPv
         CXF6kxraD3nZubSaqxGFHRP8FM4/o0BSw3gyisXEx7KjezRgsHrjXLIjadA2LXUvFmcu
         GMVHdXfttBBb1jAT41Y4pF88puYh2w2wW3fWbNx3XDw10i8w+k2i21lG7z7C5ZQid3fz
         l1woMl32uNCtFZXtkJMyso2iujiuQfxizgDcSA2Qlgtod7G9NOy2+CX1dLy11RHq0a7V
         Q/vuuyNgrJMKmfpzlDDlHbuZE5uNrqdg7e+ASg/e2RuqRUKSSdR/R/BaFpP4/kDcaQrq
         vpLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542917; x=1799147717;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2qbccyYVqYKV/S59uNSO5vMKz1nV+38kGdZ37s4jQE=;
        b=OACQJ0h/Jdja4G3lgudJwmbX/+2G0iFokvfm1D1SZure5m+08wLbi/dSGCIeuCQBuE
         rluNGlmpbcSrwkUwRFJFLsXSkvQThotPsJJgAR9gmRBWs9hDywbeQdJeOQtOQXBtTsqy
         vVTvS/Rx24CUtgUVAt8MmAJl7iuGu9yAYYWzCjYRb3soKH8jfEKcSADFNtuwulF+K6yG
         ItmS664yp7ERgyM0Swm+0UghIgGx6QPabAJsGju8yowmGWnMX6EszTyfcWrKp1rXT/4f
         nQVWORw8ghpiBMYbcO1Pr+Fsav4BjoV9o4ZaMcxruzOI3tlx+Hzbj3mz0KAdBj53APLr
         SrQw==
X-Forwarded-Encrypted: i=1; AL+hErFspBfnYOgt7y0eRuS3KVLpNBU9Pb1yOcDQSnxG0UkKGOw/DnDlAwGAS3o5GGrykj2WjgWvZ2P8NMnU@vger.kernel.org
X-Gm-Message-State: AB4q+uGFWwN5Ltq35yZi37dDHwOf0Wmju4qlumIfOd3YH9JbgismyRk4
	aZEvWMjmoSot0Y3KlOHMR1R8Yh9NQh7npMWoJWPi5rOYuTqyMcMOJfCLYrDJ4BL3WLislFpAB/M
	z+bsIZwI=
X-Gm-Gg: AZFdTZf9MRrTJglpERmkjqTWqNj7XqGYgGmJBdQjUHHfdFNIT+ZxtEBvrm7NxiSWsIl
	UQ+Go4uc9IdaZ1SwifzxzSXvYwa7Mv6I8b2si3J/fc9Zf6p5Nd+HI42VTfevya47w+BFspROICg
	zhuZuge4CcJ9btX19xdEZo/yJXMoHRXi35je5bBEScCiZ+1/sC+WjhUzqb4eiegrCtLoGJrMKr9
	2YM06OSWu2FcG95po71ppTbc1EjI0wocRhhs7V58eV+we9Pokr4dh8xKL2YmbCTeH9IU9pb6x+E
	u7+8gm/iWhmwXPXkhQmNO8Nm3NapWv3knVable++kRKHyYBX/QGKkRMX36ZxadkSOx6LqNxVQ/y
	AOTa64nnbvHUL4/SwE4d3YKKvZl1Hk5cjPmXufftIzKXQoGNg3ZGk8r1x1ApTYLxcBpjqf+NoEw
	6KyikXIeY9OIjtmQXMkkc/HB3ms9oazhQ7jdQr4LG7m+kmMWT1RcpcEigjVvzaPy407T5tlWLsT
	Vu1iN3Jgib4hWmvbNpbYgF0KHfTmqGxhNV9/G0Wni/R7B/UtauBxfX7QCmHnFx5YiOyQ6pSWIYg
	3NcLAtCV+RvhgduVp0TYkSdStRdBaTavND6kS6Jrkt+kDGJbiVNU/FjYxo1+NmoN56Xx5RsEVtc
	/HF0ZjPxD28WkNHcMylXg9p5Lim+oIU9u4pnFNuSf0PU7wHChVemQAk8Z6dDnPKbITEpTQeoZlC
	DtjLWm0xY1/iVlpr8v+L1tv63z/Q==
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr360630255e9.28.1798542916527;
        Tue, 29 Dec 2026 03:15:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm49028521a91.8.2026.12.29.03.15.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:15:14 -0800 (PST)
Message-ID: <b0a8ac3e-330c-474e-b0c3-5e188cad46cd@clyso.com>
Date: Tue, 29 Dec 2026 12:15:06 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] ceph: re-pick stale writeback context after concurrent
 truncate or snapshot
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Peng Yong <ppyy@pubyun.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
 <1798425651.6B31CC2F.011.4jyLDc0G3Bz22rr@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798425651.6B31CC2F.011.4jyLDc0G3Bz22rr@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the v3. Both cases in the changelog are fixed: the append after
a truncate, and the tail of the snapshot. The remote shrink + extend case
and the snapshot case I reported for v2 are fine as well.

But there are two cases where the base is right and v3 is not, both with a
snapshot, and scenario 2 still has a small window.

I tested on current testing (a4e6d643554f) with a KASAN + lockdep kernel
and two mounts, using test hooks that hold a writeback pass, a write() or
the vmtruncate to open the windows. For 1) and 2) the base was right in
5 of 5 runs and v3 wrong in 5 of 5.

 > +		if (ceph_wbc.stale) {
 > +			/* pick the context again, as a new pass would */
 > +			folio_batch_release(&ceph_wbc.fbatch);
 > +			goto retry;
 > +		}

1) I missed this one when I suggested the retry. If a write() is in
progress when the snapshot is taken, the cap_snap is still "writing", and
its truncate_seq and truncate_size are 0 until __ceph_finish_cap_snap().
get_oldest_context() returns these zeros:

   write 8M, fsync, truncate to 1M	i_truncate_seq = 2
   dirty 1M-12M, writeback pass starts	seq 2
   a write() at 12M is in progress
   mkdir .snap/s1			cap_snap takes over, still writing
   pass goes on				re-picks, writes 4M-12M with seq 0

4M-12M then reads as zeros from the other client, although fsync()
returned 0. The base goes on with seq 2 here. A pass that starts during
the write() has this problem without your patch too, but now the running
pass gets it as well.

 > +			ctl->truncate_size = ci->i_truncate_done_size;
 > +			ctl->truncate_seq = ci->i_truncate_done_seq;

2) The cap_snap needs the same. __ceph_finish_cap_snap() still copies
i_truncate_seq, so when the snapshot comes while the truncate is pending,
the folios from before the truncate get the new seq (the case Peng Yong
asked about):

   client A				client B
   12M dirty, writeback pass running
					truncate to 9M
					truncate to 12M
					mkdir .snap/s1
   pass goes on, truncate still pending

9M-12M must read as zeros, but the old 3M came back, in the snapshot and
in the file. The base goes on with the old seq and is right. Again, a
pass that starts after the snapshot is wrong on the base too. These
fields of the cap_snap are only used for writeback and are not sent to
the MDS, so they can take the done values.

 > +		spin_lock(&ci->i_ceph_lock);
 > +		stale = ceph_wbc->snapc != ci->i_head_snapc ||
 > +			ceph_wbc->truncate_seq != ci->i_truncate_done_seq;
 > +		spin_unlock(&ci->i_ceph_lock);

3) i_size is read after this check. If the snapshot and the truncate both
come in between, the folio is still dropped, and the snapshot has a 4K
hole there. The base loses the whole tail in this case, so it is much
better already, but reading i_size before the check closes it.

This on top of v3 fixes all three, and all my other tests still pass:

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 02bb9ee1fad0..ff87632e73ec 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1008,14 +1008,20 @@ get_oldest_context(struct inode *inode, struct 
ceph_writeback_ctl *ctl,

  		if (ctl) {
  			if (capsnap->writing) {
+				/*
+				 * __ceph_finish_cap_snap() did not fill in
+				 * the size and truncate fields yet.
+				 */
  				ctl->i_size = i_size_read(inode);
+				ctl->truncate_size = ci->i_truncate_done_size;
+				ctl->truncate_seq = ci->i_truncate_done_seq;
  				ctl->size_stable = false;
  			} else {
  				ctl->i_size = capsnap->size;
+				ctl->truncate_size = capsnap->truncate_size;
+				ctl->truncate_seq = capsnap->truncate_seq;
  				ctl->size_stable = true;
  			}
-			ctl->truncate_size = capsnap->truncate_size;
-			ctl->truncate_seq = capsnap->truncate_seq;
  			ctl->head_snapc = false;
  		}

@@ -1583,6 +1589,7 @@ int ceph_check_folio_before_write(struct address_space 
*mapping,
  	struct ceph_fs_client *fsc = ceph_inode_to_fs_client(inode);
  	struct ceph_client *cl = fsc->client;
  	struct ceph_snap_context *pgsnapc;
+	loff_t isize;

  	/* only dirty folios, or our accounting breaks */
  	if (unlikely(!folio_test_dirty(folio) || folio->mapping != mapping)) {
@@ -1604,6 +1611,13 @@ int ceph_check_folio_before_write(struct address_space 
*mapping,
  		return -ENODATA;
  	}

+	isize = i_size_read(inode);
+	/*
+	 * Read i_size before i_head_snapc: if a truncate that came after a
+	 * snapshot shrank it, the check below sees the snapshot.
+	 */
+	smp_rmb();
+
  	/*
  	 * Re-pick the writeback context if a truncate completed or a snapshot
  	 * took over i_head_snapc since this pass started.  Pending truncates
@@ -1634,7 +1648,7 @@ int ceph_check_folio_before_write(struct address_space 
*mapping,
  		      folio->index, ceph_wbc->i_size);

  		if ((ceph_wbc->size_stable ||
-		    folio_pos(folio) >= i_size_read(inode)) &&
+		    folio_pos(folio) >= isize) &&
  		    folio_clear_dirty_for_io(folio))
  			folio_invalidate(folio, 0, folio_size(folio));

@@ -1651,10 +1665,10 @@ int ceph_check_folio_before_write(struct address_space 
*mapping,
  	 * not look like a truncate.
  	 */
  	{
-		loff_t isize = ceph_wbc->size_stable ? ceph_wbc->i_size :
-						       i_size_read(inode);
  		size_t start, end;

+		if (ceph_wbc->size_stable)
+			isize = ceph_wbc->i_size;
  		ceph_folio_dirty_range(folio, &start, &end);
  		if (folio_pos(folio) + start >= isize) {
  			doutc(cl, "folio at %lu dirty range beyond eof %llu\n",
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index ec3b9a284259..58b709ba8e75 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -674,8 +674,12 @@ int __ceph_finish_cap_snap(struct ceph_inode_info *ci,
  	capsnap->btime = ci->i_btime;
  	capsnap->change_attr = inode_peek_iversion_raw(inode);
  	capsnap->time_warp_seq = ci->i_time_warp_seq;
-	capsnap->truncate_size = ci->i_truncate_size;
-	capsnap->truncate_seq = ci->i_truncate_seq;
+	/*
+	 * While a truncate is pending, the dirty folios this cap_snap takes
+	 * over are from before the truncate.
+	 */
+	capsnap->truncate_size = ci->i_truncate_done_size;
+	capsnap->truncate_seq = ci->i_truncate_done_seq;
  	if (capsnap->dirty_pages) {
  		doutc(cl, "%p %llx.%llx cap_snap %p snapc %p %llu %s "
  		      "s=%llu still has %d dirty pages\n", inode,

Thanks,
Xiubo
