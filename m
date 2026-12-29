Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548972;
	b=J0NJUYQjobsXpPD3uRX0RNgXshm1euxOl+1cD/2hohuOfHog27XUx/ZpxqFfqkul3INj
	 /qaaWPnknJ6NTob6gN2hUzi/9HZGcd5uhh9mnrz07cWoVHjl3YLqYr+N6BZ+crURLPAAd
	 G/wHCTKJm1EahsCshPPVWJiI862YHLYJq76l9t8McIX0Yr2kyKFKF102UJEuC8cmxfgSR
	 RAf/+kiZ7foGpLBPwTYD2Rl5SZEdL5NyWOeKpNKwoM7Tdmkhl5Fs0RnB5ZRZcOWOH102x
	 W4mvg0e2uO8YnpGHZTvAL5VLW++gODMxgRPDaCuX47E0txJaKi3cIC7u5C2JHy53qpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JVASgcgpE+Vu1jJxeG/mNXVH7kKBBKMv5RrwLxkE+VQ=;
	b=jTtC3jXQk0fs13YgYifHTgsgVnNIZHCEM1Tq5m5pKzBFb0yYtEzy9uq9sL4Julrspfaa
	 qBCWvPe9ICVzeavORwegaBmL9dMR5Tq3ityoyZTP3Bc06mHF5dpz+W5XF/tVRCSONxqhg
	 XfUIm4SW8LoWFkaEQQoDAZQG51BOjYoaIS8lP/LzDNmDMaSBCDQSHvsmDIpSHx5Wck7Kf
	 UxZ3FOwOhEQzNWH/dnW2zieJO5u6SoP9LZ/9Mt6Vw5us6waepjO/acT5Wnv9nQC5qbekB
	 P/8e1LCXaYuwLwQ0wZAmnZemwnX5Ikks0J9U7w8ZzcoYpGxQlfVxmutmoAdmhJgb8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=UjPHsL9n;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41BC606A330
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 12:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41BC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=UjPHsL9n
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso41254905e9.1
        for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 04:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798548970; x=1799153770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVASgcgpE+Vu1jJxeG/mNXVH7kKBBKMv5RrwLxkE+VQ=;
        b=UjPHsL9nhslKoVF7tV65BZfjSrPzgrfVjKjeODmGLKLqAPZTIWsfei6C/TsweWstVw
         upIUOrsg1nO0MHTaZyjs7PS+QnWY+2OOuPFB6CfHW3aK+DEOS9IGLhpzo9YbJc+p1tPW
         kw277D1qsxNPbUkXl1oZVRZOaW5xrlQfikChrCQ88BXfYT8XYeTgHuoMm9IVDfSTRDMc
         pEf/K20cchgcW4MrttfCV03292BnnWXUDey4TeVuTPKNvtuI4U1RoCOl/w0OKQeXYjdR
         aAVZgbd33cT6cj77QLENFTxKjgTgsINs7u6jST5nmdEQqdy60Evrpp8YYl8etCZaAZV9
         yePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548970; x=1799153770;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVASgcgpE+Vu1jJxeG/mNXVH7kKBBKMv5RrwLxkE+VQ=;
        b=HjHhHpC2JLwQgBZndn8p/MttXGWK7pv2pwiVsLaB5QrI1ulMiKM5Ke6xUuUm5VRj1G
         c9ZYCLOs1cA8aLU8fXu/9S/9P5igR6Aa1SyKdKfhiHv5Hl6Bwsf/HjftLfr59Nwur9Z5
         Fb/sB+h6z2wAafrxWgflXCz9SUR1tBGQ/sf7kgzQi1WERBSK8mFoSxnml1nf9wkyyYEB
         1JfPfnkmKgbkLk59TPjB8Jp95leCprMq3E3h6ULhq5QN96bpPEYZ8NbK5QH5vTpdRzwx
         ApTRLcOHwu1gf8Z1D4DZ2UkHHTGDnqS6S6+OcCtg+C0bS4vtcHV3sX5Mp6jufG1RyWka
         Qdyw==
X-Forwarded-Encrypted: i=1; AL+hErGBSrnFrGVx379Pox25N9UUH8YMi6fNeUvbXQvGyQFWzjtHLIwUQ+d6c+sf30UcmIgcb3RRIap8NrbU@vger.kernel.org
X-Gm-Message-State: AB4q+uGPI7ezFQYe9GNYO4RqUunutPiAYhclic+Qp6Di2MnReiZm5zI/
	q5JPA9O5rpjOQzZRW2SlZ1yTo5b+PIGDASZYXSamzhLy5vVqLlSiAwg077WapwBMfnI=
X-Gm-Gg: AZFdTZca/TDGS5wMe4UTme6SfeqgFhthoxCmv9I4seJhMQcGY7KRzyf/+UEVnD8E7GO
	XhwcLNZX0fQDurOFFKPorSKX29UoK5m6k+oeUEMIkY04kkXCRm9AcATz8PZCi6J9XRVXVFKQcpK
	fvcgSiJ61BYR8NFzJeB4QKozlmE9LdSCdqcfyYXRCgejSrki0M9liGJbzSimgWgKU7o0u4SNH1F
	oOkWkZWW7jAA3+mmpkf3PqjfsjzDSZu9IYuZfokzQh0JBJvQkjJyRKC3fPkvYptviBxCwHEoUqv
	1ercJyYwDfrSvXTNjWDukYeCfmLje6R60N+hu6tVPWkw9XRNHgEi45F/wjMpTyXLQXqgEAlLqy/
	lX9jWR1gnYjCh6jpXWnluDgMqAAk4KLK/qeGwS9hpBzUnD41io53hhBqF7y5IgdwN1Nnmlo377C
	dsxpIn26P8ZU15Cy446owMvCeJJOiXB+fLPQ9qDGfQ1kXAXl+504x1Hlc3skOcJ+pXvgJhAt9Y7
	sCPfz84/vp610I3AjDDieNNo7r+8lc63p4FWheALXcKar2JaVKGluTBKGaAL/seJ0dVytPf6Q5V
	Gu5mqXDpZjBOqRMUpoigQiCnrgsbw092oENx8vHAHCDbSgQWxplLKsgBAMZvqM5gYyGBCGNNPgr
	teshr1Ba3h7BDzC2HYkeHyvJ2Rm49NWGazwQq9M0juPIAgsSMI4XAoK+2KNUDB+0Kr1yYtyYnyW
	10KywV
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr360915075e9.11.1798548969924;
        Tue, 29 Dec 2026 04:56:09 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm171737745ad.20.2026.12.29.04.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:56:08 -0800 (PST)
Message-ID: <5ea2df18-72ec-40b4-81b8-375b05c4f773@clyso.com>
Date: Tue, 29 Dec 2026 13:56:05 +0100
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
Subject: Re: [PATCH v3] ceph: validate file layout from MDS replies and cap
 grants
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <bbcccb2a-3267-49da-8c58-9f73dea95ec2@clyso.com>
 <20261229103846.487553-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261229103846.487553-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

Thanks for v3.  Both problems from v2 are fixed: the files that
cephfs-data-scan recovers with a 4K layout can be read, written and
removed again, and a rejected entry no longer disappears from its
directory.

But I found one more real case, which I missed in v2:

 > +			if (!layout.stripe_unit || !layout.stripe_count ||
 > +			    layout.object_size < layout.stripe_unit ||
 > +			    (u64)layout.pool_id > INT_MAX) {
[...]
 > +				return -EIO;

(I_NEW branch of ceph_fill_inode())

cephfs-data-scan can also create files with stripe_unit = object_size = 0.
Truncating a file to 0 leaves its data objects behind with size 0.  If the
metadata is lost and the objects have no stored layout, scan_inodes takes
the size of the largest object as the object size, and 0 passes its
power-of-two check (src/tools/cephfs/DataScan.cc):

	if ((accum_res.max_obj_size & (accum_res.max_obj_size - 1)) == 0) {
		chunk_size = accum_res.max_obj_size;

I wrote 8M files, truncated them to 0, lost the metadata before the
backtrace was flushed, and recovered with cephfs-data-scan.  They come
back with

   stripe_unit=0 stripe_count=1 object_size=0

Without the patch, stat, read and "rm -rf lost+found/*" work on them, and
so does setting a new layout with setfattr.  With v3 all of these return
EIO, so the kernel client can neither remove nor repair such a file.

The tool should not write such a layout, but filesystems may already have
them.  Could you let the inode in, leave its layout unset, and fail only
the I/O?  ceph_alloc_inode() already sets the layout to zero with
pool_id = -1, and the later check in ceph_fill_inode() already ignores the
bad one.  On top of v3, this works here:

  - drop the I_NEW check in ceph_fill_inode() quoted above

--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ int ceph_uninline_data(struct file *file)
  	if (inline_version == CEPH_INLINE_NONE)
  		return 0;

+	if (!READ_ONCE(ci->i_layout.stripe_unit))
+		return -EIO;
+
  	prealloc_cf = ceph_alloc_cap_flush();
@@ int ceph_pool_perm_check(struct inode *inode, int need)
  	if (!S_ISREG(inode->i_mode))
  		return 0;

+	/* the MDS never sent a usable layout */
+	if (!READ_ONCE(ci->i_layout.stripe_unit))
+		return -EIO;
+
  	if (ceph_in_snap(inode)) {
--- a/fs/ceph/ioctl.c
+++ b/fs/ceph/ioctl.c
@@ static long ceph_ioctl_get_dataloc(struct file *file, void __user *arg)
  		return -EFAULT;

+	if (!READ_ONCE(ci->i_layout.stripe_unit))
+		return -EINVAL;
+
  	down_read(&osdc->lock);

With this the recovered files can be removed, or used again after setting
a layout.  With forged bad layouts, buffered and direct reads and writes,
hole punching, copy_file_range and reads from a snapshot all fail with
EIO, also with -o nopoolperm.  So does opening an inline data file for
writing, which divides by zero without the check in ceph_uninline_data().

One difference to v3: an inode that got a bad layout keeps failing I/O
while it is cached, even if the MDS would send a good one later.

Thanks,
Xiubo
