Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=118.184.176.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173614;
	b=niyF7TtEyz+cI2rH6/cPIcooKguRciv8CA9GwmuY/YbsK6EffI2I3YTFB488eGknR5ek
	 U1yX29tkh93xP37jko1hNHSDvehayVrM8N9pFBnom1WtdRxNkymrT7ap/Uu0HgCWB2ea9
	 ldqjKJAhxMfr/fUPVr63pS0gfe8CT+SlCIsbSHlKrcuF1LwnqVAOpAXqmFN38Xkph2HdC
	 DjaQCRmCU/YHvU52fIW0lyUw061ML05cuQ6R+pug9w9ZLENVYeEfwntTJMrYQYkIqJfNm
	 3+eeLDyq81DnkklJMALn7gMPTh2ny2kenAo2uRwQvmYDRxZaBRwocorzQNTh9YSoCxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=w21SNadT88DFFaEMgDuOq4b56x0ScbrSi3yUpgVVUCo=;
	b=qfC8up35yii4/lpgI5+GdnP8PuqL6PpKSwojYDyU06G7G55g61HTGec1wF2Yiao2/EO8
	 nFCAFUhpqzvkzEr7TSklWgSd4Fmr9lhc80t1rosJg8zf8p5R6yY42ducOKJAihvs2wJFz
	 iMCzD4SSmYJ/Te1GFJr8cjxYswWRzDEJEL6Xk/R6HUpWROKFXGvrhczyjPxHy0rj5eB0x
	 cT1tIkBUd0Q/UEVafbd8uOmkv1RYB3+Kbrzhc/TpQuG7JzVQsgIa86AINLGy7gGwLnoxv
	 zkMchAfw7HR5xZ4MqV1t0HFPKppkl0x6RLB2ZlQZstv507tDI6KjDO4u5few2RRkLHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pubyun.com;
	spf=pass smtp.mailfrom=pubyun.com;
	dkim=pass header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=l6Fcx70g;
	arc=none smtp.remote-ip=118.184.176.68
Received: from mta.pubyun.com (mta.pubyun.com [118.184.176.68])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9BAB606A31A;
	Fri, 25 Dec 2026 04:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pubyun.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pubyun.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pubyun.com header.i=@pubyun.com header.a=rsa-sha256 header.s=mta header.b=l6Fcx70g
Received: from mta2.pubyun.com (localhost.localdomain [127.0.0.1])
	by mta.pubyun.com (Proxmox) with ESMTP id 1584230ADB30;
	Fri, 25 Dec 2026 12:40:11 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pubyun.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:from:from:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=mta; bh=w21SNadT88DFFaEMgDuOq
	4b56x0ScbrSi3yUpgVVUCo=; b=l6Fcx70grBbf4V7Baj55D0xzrmqmq+7pCwwhg
	ddj7ZmmyAEMyEt8eHynWtEb1QzjO8q5GhMtKN4tXP8nDXsBNCGIg+bn5RQgymk+z
	+XowWiD7Th24SbIi+Rd1uf+roohTEuftYHdGdzJt0U9pXUn9G5rxJKoAzldMlx3r
	xz3dV3WXgBoAiL3AhWeCPsyPegQ1x1MiO3vSOVNsPxl1th4BMQj4jqOPUYBBGA0q
	caXNkjF6+nRtFPrz5DG3acK9liYSXBKrJJQzgYBfcWBeV6Q6tZSVhYBqwBiFuK5E
	f47PoMYViI3YcJB5G/YkKHGVeG0Qst3ECgl1k8P3wDkBjjnjw==
Received: from pubyun.com (service.pubyun.com [118.184.176.3])
	by mta.pubyun.com (Proxmox) with ESMTP id E304F30ADB47;
	Fri, 25 Dec 2026 12:40:10 +0800 (CST)
From: Peng Yong <ppyy@pubyun.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: drop failed writeback folios and report wb errors
 on close()
Date: Fri, 25 Dec 2026 12:40:10 +0800
Message-ID:
 <179817361084.1208087.5398332660147446347.ceph-p4-review@pubyun.com>
In-Reply-To: <1798096837.6B2CC7C5.000.4jw0dK1rYMz5Z5T@fangwg01>
References: <1798096837.6B2CC7C5.000.4jw0dK1rYMz5Z5T@fangwg01>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 24 Dec 2026 15:20:36 +0800, Daolong Zhang wrote:
> When an asynchronous writeback request fails in writepages_finish() (for
> example, when ceph_osdc_abort_on_full() aborts in-flight writes with
> -ENOSPC upon receiving an OSDMap with CEPH_POOL_FLAG_FULL),
> writepages_finish() records the error via mapping_set_error() and ends
> writeback, but leaves the folios in the page cache as clean and uptodate
> whenever CEPH_CAP_FILE_CACHE is still held.
[...]
> Fix this by:
> - Removing failed folios from the page cache in writepages_finish() when
>   rc < 0.
> - Implementing ceph_flush() in ceph_file_fops to check for any recorded
>   writeback errors via filemap_check_wb_err() when closing a writable
>   file, without forcing synchronous writeback or advancing f_wb_err (so
>   closing a dup'd fd will not hide errors from a subsequent fsync()).

Hi Daolong,

Thanks for the patch.  This patch bundles two distinct changes; I would
suggest splitting them, dropping the ceph_flush() (.flush) part, and
re-sending the failed-writeback cache eviction part as a standalone patch
with a few gaps addressed.

1. ceph_flush() (.flush): errseq_t sticky-error bug and VFS contract

> +static int ceph_flush(struct file *file, fl_owner_t id)
> +{
> +	if ((file->f_mode & FMODE_WRITE) == 0)
> +		return 0;
> +
> +	return filemap_check_wb_err(file->f_mapping, file->f_wb_err);
> +}

There are several issues with this approach:

(a) ERRSEQ_SEEN is never set, poisoning future unrelated open()+close()

filemap_check_wb_err() calls errseq_check(), which is read-only and never
sets ERRSEQ_SEEN on mapping->wb_err.  When async writeback fails
(mapping_set_error() clears ERRSEQ_SEEN) and the writer calls close()
without fsync(), any subsequent unrelated open() of the same inode samples
f->f_wb_err via filemap_sample_wb_err() -> errseq_sample(), which returns
0 whenever !(old & ERRSEQ_SEEN).

As a result, even after the pool-full or I/O condition has completely
recovered, every subsequent writable open() + close() on that inode --
even if it writes nothing or all of its writes succeed -- will keep
returning the stale -ENOSPC / -EIO forever until something calls fsync()
or the inode is evicted from cache.

(b) Switching to errseq_check_and_advance() in .flush does not fix this

- Advancing file->f_wb_err directly via file_check_and_advance_wb_err()
  breaks dup()/fork(): closing one fd would hide the writeback error from
  a subsequent fsync() on another fd sharing the same struct file (which
  is why you avoided it).
- Even calling errseq_check_and_advance(&file->f_mapping->wb_err, &since)
  on a local copy of file->f_wb_err to set ERRSEQ_SEEN without advancing
  file->f_wb_err breaks the errseq_t contract: multiple VFS paths call
  filp_close() and discard the .flush return value (close_files(),
  __range_close(), do_close_on_exec(), and do_dup2() in fs/file.c).  If
  .flush marks the global mapping->wb_err as SEEN on those paths, the
  error return value is thrown away and a later process that opens the
  file to fsync() will sample a SEEN errseq and get 0, silently losing an
  undelivered writeback error.

(c) Mismatch with Linux VFS semantics and incomplete coverage

Because ceph_flush() neither initiates nor waits for writeback (and CephFS
should not pay the NFS/CIFS close-to-open synchronous flush penalty on
every close()), most write()+close() sequences where dirty pages are still
in the page cache or in flight will still return 0.  Linux VFS documents
(Documentation/filesystems/vfs.rst, "Handling errors during writeback")
that writeback errors are consumed via fsync()/fdatasync()/msync() using
file_check_and_advance_wb_err().  Once ceph_fsync() stops losing writeback
errors (addressed separately), CephFS should not add .flush.

2. Dropping failed folios in writepages_finish(): good direction, please
   split out and address a few gaps

> -	remove_page = !(ceph_caps_issued(ci) &
> +	remove_page = rc < 0 || !(ceph_caps_issued(ci) &
>  			(CEPH_CAP_FILE_CACHE|CEPH_CAP_FILE_LAZYIO));

In writepages_finish(), Ceph has already cleared dirty state, detached
snapc, and will not retry the writeback.  Removing the failed folios via
generic_error_remove_folio() while holding the folio lock is a reasonable
way to avoid serving unwritten "ghost" data from clean uptodate page cache
(concurrent buffered writes and ceph_page_mkwrite() are serialized by the
folio lock and folio_mkwrite_check_truncate(), and folio_detach_private()
runs beforehand so ceph_invalidate_folio() will not double-put
i_wrbuffer_ref).

If you split this out as a standalone patch, please also consider:

(a) FS-Cache (-o fsc) invalidation

ceph_submit_write() calls ceph_set_page_fscache() and
ceph_fscache_write_to_cache() before submitting the OSD write request.
When writepages_finish() later calls generic_error_remove_folio() ->
ceph_invalidate_folio() -> netfs_invalidate_folio(), it only waits on
PG_private_2 and does not invalidate the fscache cookie.  With -o fsc
enabled, a subsequent local read can therefore still read back the
unwritten data from local fscache even after the RAM folio is dropped.
Calling ceph_fscache_invalidate(inode, false) when rc < 0 after all folios
in the request have been unlocked (similar to
ceph_fscache_write_terminated()) would close this gap.

(b) Synchronous write_folio_nounlock() error path

When ceph_find_incompatible() triggers synchronous writeback of an older
snapc folio via write_folio_nounlock() and it fails (err < 0 &&
err != -ERESTARTSYS), write_folio_nounlock() similarly clears dirty,
detaches private/snapc, ends writeback, and leaves the unwritten folio in
the page cache as clean and uptodate (after having also called
ceph_fscache_write_to_cache()).  It would be worth auditing and handling
that path consistently as well.

(c) Comment and commit message details

- The comment right above `remove_page = ...` in writepages_finish() still
  only mentions losing the cache cap and should be updated.
- It would be helpful to mention in the commit message what happens to
  partially overwritten existing folios: dropping the whole folio causes
  subsequent reads to re-read the pre-write on-OSD contents (consistent
  with the persisted state once dirty state is discarded).

(d) Rebase onto current upstream tree

The fs/ceph/addr.c hunk (`@@ -1282,7 +1282,7 @@` and `if (num_ops > 1 &&`)
does not apply cleanly to current linux-next / ceph-client testing
(where writepages_finish() is around line 931).  Please rebase onto the
latest tree when resending.

Best regards,
Peng Yong

