Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229179;
	b=EvPkygz1qhYqLZswR1MDit9oTwASJEbh51Xb+JXF4NyMmXT9xbIdcbVCISVj8hgtY4h/
	 gDkc36HAIcOqYlDBIZpJqjla9VTSiGOJLb13Re3CbJI1RdlN44R6H4iCCZOjXUboHuSTp
	 yt3VC0YJh+QTP6yVdobZgFdYMRb4nXnJI1JRQC/W5icsSnBl8Ji90FF4/hF3aWPuba3AZ
	 B2RWknoxmcQUbqI2i2AXoIadioHbhTXGJoZphfrhI9l57Su/h1ddfsXzyphE5eoOgdzRG
	 I/c2BJ1N6s/Wj4qs1JrpD0XKdmT2nA37vndamxPmIOZfidbqmjFXUE3byYUQQaXN7mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
	b=dQcyJnNPO3QkNY+hc1SitwndqcWK17j5JA1dWRCsXqzn/gXnm3wARna8oQpXh2t1u/Yi
	 axipDCbtrQ+zZii5mtTTmKt+XeLFxxRERH9+gV2HsKEHfg+LBxm9RnynYQyxQY66igAl4
	 Qvd8QMs3YMt/Rev3QTnk7tTsSph0ffcOr3kI8nv2LR5akbKx6EEwNz74uw9rYcYlaKI/0
	 Y/dgS/kDvA6vojhwyavajMbxOqHzy5uI8rbdcDfyTJdIgcHWoTIeIYkMEKdi/du9Gb9Dy
	 rP2C76MDc3xJV+8ymydqO91TbTRmlYKBmax4WkUJVJNoHrg3QSPlElJTCv0upmPlF9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5NwBCBL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C864606A31D
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 06:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C864606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=R5NwBCBL
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso2608061a12.3
        for <ceph-devel@vger.kernel.org>; Sun, 13 Dec 2026 22:19:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797229177; cv=none;
        d=google.com; s=arc-20260327;
        b=RYA8ILNIWOysQjsC22Ecd/81+zGe2d9NBL5UyX7or9lUQHrPh3VgG3uZFrbaQGthji
         fGTXk4h4iBWvfL5WgIxzQ+c7c+0XjwHZyAf5tU/gjiPtnfxpRcvdXU/2s+HdGOXK8gjC
         Hs8l9mEwScH3QXEi+wuQnt74lPTtq6YvmYCrOr/zUW/6hU6M/D+GQSPKqux4P3b8QXHk
         25cwQQjfL7etN+/AeEQODnCnAoCpKpyTsiNWg8ovIGc9zXAFK5otHtsx7PexxpZ+5IcJ
         h4NSsg/nc3ngd9KLbNL1Bi19N3ZoZOGZBtg8P0jY8coC6cop8xPQpS9ifMtmYmfPPNta
         +bRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        fh=VF3gzEDu9wTnVLhnd+1palzU3f8g/6IALeF7Q/Hfnmk=;
        b=FHbfcRdNt0mztWCUwb81uqom03L4UPKcrd9AnDS2NJbFUiGaoy3Ypu/mnen1swmIA0
         ETlVrKhVun0zPhCU6alztoIokvk1o4ApMIV81xHmIOuLkI1/UpM+dr4S5QgrfM9q9nFs
         U5wk7y+w1dIOfAwv3vxjFWroJfZJuf65LKN/FPyp8CnkzG44OhBioHiYmJ9/JfarYecU
         VTUS80fpTkEalf7HQtxNpZjJyqJLz0LY6DjMGeff1vOqzwm5l5EZ9QQZNba2sShHYVHJ
         rSYZtrEne6MuOGhBQOiBPuNZm/1W+nGA+9/xktG/R0Z6sDlAvkbBaksAG/1Bofb+2uxj
         JL/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797229177; x=1797833977; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        b=R5NwBCBLV2hF3k/B7IWNIFgPtTbTFmlZ7NbN+NVglnI0s+1q80UaZtB/rD4KynmTaY
         Ogauk0W52MEihdNGZki8gCdwr9cXObLXag9Ijk5iVh29HOY5raj2+mVgA1xfLKBM7FCl
         KFid+Zg5pymMf+RjNraRlM0jdoNAuCPzzz+UIdPQaDwvH0I/RnfOJ2mexAjw7xu4wIn4
         tzOWetD3NPb0IuUV1XpCYeuWbwxFSbcZ7MAbqxgQSWYlGEbQ/tdp8kYLVCFSo+nG20QK
         LKQmx+hf2vEoId/jvSUx1Z9SDAaywuaAZh7/M9E4rC0j6U3HCU62AKpznDtoIjpOe7RQ
         IhDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229177; x=1797833977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pL7yg51kaTRO1WRBr3U0DIBHB1Fyrk7YrF2dYg/Ncqw=;
        b=AfHwnHsgRxXiZpGuh3i4j06XVruuFxE7ELex2MzWt/wzlkVY9+N5OilLtehvw6iD3i
         MMPfMGyGgrybrzhCRdq+XJiiI/d6dd6UwlWdLYKK60T8Mvq38BMmAJxp8xBnRCCPr8sw
         6PG/TkkKSPpFc2h6zlw/JlqUjsvlMRNTZzCL12mrJ617vxR2W8IlMrO3bpjmETtq6HNW
         kPnH2O69iuoFFK12D0JQihKQzY8scY9chBpWXioCxGPv9cgN0m6wVBplMUahQlJH6H3C
         Kz0g4QehUzDDsf6Ulnx8mhefT8Z1hD+I0Axy2744VzZLN5QT2gijx0POGDpf2Q0CdWU9
         5a2g==
X-Forwarded-Encrypted: i=1; AL+hErFqJwNzs1JhBin7zd7sAPZ1piiunWrHwJfdSU4cbWBpgrz690PxWt5rkwU0G6clwkqItjcTMUt4lyWX@vger.kernel.org
X-Gm-Message-State: AB4q+uEPK9BpqvXDs4/1NdrhEBJ9pSDylVPoz6yhUiZDTX2L7a+O3b7w
	BlNRaJFu0yq0QRKb4sR0gawaSml4mKT3rkamKPWS0P/8jen5CWjw1DDk4glh5s4e0csO8ESr8IB
	mPXJdhF2/LMMqp6CFTdwCly06Sz88dNPAC9szNTaNqw==
X-Gm-Gg: AZFdTZeaMiEGte826SODdyL0sXPRtwjUYOcJSIU/pPbFUi4uRz/qA0HmSS8QQ+c59wB
	WnxDy83I0VIvYZO5Z4n6nSjqf9YrGbKXOQkTPbVAdTEoLLyUwcjmoBhuJx+wtnkrAAJOODn7+kt
	1Dinhpm3h5YhV8b0Ly9/dIlFkGhBpnPWdSlip+RX+v/N/5HsjM9hwGG8aLyb1PO7w7AH/PHBss7
	UsuZatekVWTOr/Is/VYf+L9JTME2x8Ov+86gIe1eli3NUChEJvT8VChdqqECReWbng3pNaNIB8C
	C56YdS/CDE5N6kLVsZwLkxt/e/nhVeCwktApm4wHYXxkkUFwDyGI7bzEucYibMnmivLVQ8UyslU
	4xXJdrgGHQdHG8y0BLbN3TMxNNKfYHhvnZMWRA6xNbLw5C9BXfDfKlVYIt47ua3d3ne1PLQxsaM
	nqmQicgxdf6o8O+gFTb8frIdn8vwk=
X-Received: by 2002:a05:6402:c74f:b0:6bc:2073:15d5 with SMTP id
 4fb4d7f45d1cf-6c36887744amr2607547a12.3.1797229176874; Sun, 13 Dec 2026
 22:19:36 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
In-Reply-To: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 07:19:22 +0100
X-Gm-Features: Aa3M54pK7bMx0i8TJ_j2UUGymW0X7n5eknbJn9nsTokNiHaNmPqOmza9e_gpkCY
Message-ID: <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: anhnh.4work@gmail.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

On Thu, Dec 10, 2026, Anh Nguyen Hoang wrote:
> fanotify allocates its buffer for this 28-byte handle with kmalloc()
> and does not clear it. A FAN_REPORT_FID event for such a directory
> then carries 8 bytes of old kernel memory in parent_ino and copies
> them to user space.

I tested this with and without the patch, KASAN kernel booted with
init_on_alloc=0, CephFS from a vstart cluster, nfsd in the same VM.

Without the patch, 20 FAN_OPEN events each for d/.snap and d/.snap/s1,
as root and as uid 1000 with an inode mark: in 70 of the 80 events
parent_ino held a kernel direct-map address, in the other 10 some
other leftover heap bytes:

  ino=10000000001 snapid=ffffffffffffffff parent_ino=ffff888109242800
  ino=10000000001 snapid=2                parent_ino=ffff888109130d00

So what reaches user space is mostly a kernel pointer; it may be
worth saying so in the changelog.

With the patch, parent_ino and hash are 0 in all 80 events, and the
handle equals the one name_to_handle_at() returns.  A handle with a
parent (d/.snap/s1/sub) is the same with and without the patch.

> This changes the handle that NFSv4 LOOKUP returns for these two
> directories. [...] After a server update, a Linux
> client gets a different handle from its next LOOKUP, drops the
> dentry and detaches any mount on it, once.

Confirmed as described.  Without the patch an NFSv4.2 LOOKUP returned
parent_ino == ino for d/.snap and d/.snap/s1, READDIR on d/.snap
returned 0 for s1, and "ls -l d/.snap" detached a mount on
d/.snap/s1; NFSv3 returned 0.  With the patch all of them are 0 and
the mount stays.

I also tried the case you did not test: an NFSv4.2 client stays
mounted while the server goes from the unpatched to the patched
ceph.ko (nfsd stopped, cephfs remounted, nfsd started, dentries
dropped on the server).  The client's old handle (parent_ino == ino)
still worked: stat of d/.snap/s1 succeeded and the mount on it was
still there.  The next "ls -l d/.snap" switched the handle to 0 and
detached the mount, once; a new mount on it then stayed.

=========================

Not caused by this patch, but found while testing it: decoding a
handle of a .snap directory on a cold cache fails and leaks a dentry.
On a fresh mount, open_by_handle_at() with the handle of d/.snap
(the bytes name_to_handle_at() returns) gets -ESTALE, and the umount
then hits

  BUG: Dentry ...{i=10000000001,n=.snap}  still in use (1) [unmount of
ceph ceph]
  VFS: Busy inodes after unmount of ceph (ceph)
  kernel BUG at fs/super.c:731!

This happens the same way without and with the patch.  The debug
log shows where the dentry goes:

  ceph_handle_snapdir: ENOENT on snapdir 000000009facd9c7 '.snap', linking to
    snapdir 00000000ea6015a7 10000000001.ffffffffffffffff. Spliced
dentry 0000000084356b83
  ceph_lookup: result=000000009facd9c7

d_splice_alias() in ceph_handle_snapdir() returns the existing
(disconnected) alias of the snapdir inode that fh_to_dentry made, but
ceph_finish_lookup() then returns req->r_dentry instead of that alias,
so the alias's reference is never dropped and the lookup does not
return the dentry exportfs expects.  nfsd gets there too: after the
server update above, the client's GETATTR on the old handles left the
same .snap dentry in use, and the server's cephfs umount hit the same
BUG.  I will look at that one separately.

For this patch:

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
