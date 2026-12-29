Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506425;
	b=4SCooG+nd0ACbXxhU7DZqWGqY4JhpZ1+4vt6IwDzMBPKBuaF5S+TfeL+TWNJ54KeUnMm
	 yuNifh3a+Dkt+Pe7Zts+Z/nLy5KQ58aY3dXnqx43VBBA6Pv/KoWpGeq/zZdhLNqu7GrHg
	 dvfjVghucoHGyqLbsgT/xNTRYbTIg6n1RuVu0KI3Tt/AAirZfOHvFUbf0MZ/dsZNnIWuZ
	 mRbS2Xr4I9tBKmmXHfIK7JvjKuv8DgIRyIAn7HS75L8hfO4SgPD/zvGHMIWwtjK0GyPDh
	 8KIHOBzYxOJDMwu9nYbcQU0oPid7O22PW0Ze2rH5j2Hgxs4bE4DI4OwAoKKXL+lB+iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=F/UMjBOpWtPVT7mIjpyCy2Qws8MDvDaTofutTD7OOok=;
	b=v6qHprNc3lWcC2AvbX478KMFt8O6EPPbBWvmnusCkjghrdd+P7/uxPU4QGKEdFnIvoOP
	 yfaiY1Ckcl8RfzUuygMZcEv8e1Jh7IqCXvhJ/Iohs+CVb1ocDryw1PbJVMbb1X5Xt8iGq
	 jCE+G0MzniOM3ZliRkv9SyeuC0YORqZNY+YExuSYGKUout/4F1WMOjMSWbpr2TTuKWiMF
	 W2Hv2WfC8mWSs19MMf2jy3hYAcqklk5brWrya/uucjTwgxzak7g+cBILrEo4aD+1YYfz9
	 Jg8LYUSh2gpFx/ITCG7NoD8pGdI5/l5cm3Vlx1zwD6cIStUpKjRndntHaBJsMhBjvng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YLwLHUPC;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BEA606A31F
	for <ceph-devel@vger.kernel.org>; Tue, 29 Dec 2026 01:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YLwLHUPC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso3318038f8f.0
        for <ceph-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798506423; x=1799111223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/UMjBOpWtPVT7mIjpyCy2Qws8MDvDaTofutTD7OOok=;
        b=YLwLHUPCPD7zVv4/SG6w9k0ubmnmT18OwR569B5NGg5VQjf+1tt0bH+9RrUnUSeO+I
         1Q1nZ2d84Utsx+Y6KbcpY3eYTx7HMrYfkGKXsQXS5EIVJd0QYWDK8gXMc0PX0nEjOpA1
         Tj2xsFmMcWEVa2fhl8FJGU/VVbbcTBqunAZ55musdmiQQhcCC2bVlhKT90sQUZw0wKbw
         wWs3vt4RoXNJvUiWCeLNkwxS3vJZL54UeYrgGhesmJRHI4EWMMboKj6Hh/W63LWGybVI
         yGXZG7ZDQox6g5b6mDopaOpjGSDftsG0q+AOgyI+G0lMHth9YJxuEYkDt+sKP5rpo5Zz
         A4mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506423; x=1799111223;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/UMjBOpWtPVT7mIjpyCy2Qws8MDvDaTofutTD7OOok=;
        b=aQjTkM6gCBhtLOQC7P7Wp8Dg1zfj/5dzpEKBMaZDPJie2UtFwSynjhYdz3Xu3jtWhl
         ji7VJm6lw4VO0X+Ht7jVXE6+5DjnHx7FpexBbxsAvtruBn6BAgXSJjntrk6yNzIpFWbk
         sERLPzFAM1k4xjKihURS4P/lBRCXdvK3MmScdyUxZ16lqepB2ZnJBpq4VrL6g9IKbEbq
         rH3rfUmVEKcaJ/k98Kn7lczF04Sieecxb+LLTTsiMCW5BsHczW5rKI9iDVRu+RDcT8n0
         FuC1vkA+MuJRGfB+YcEhOiXDeLkj6s6Qxrop+3nEuEj9D3VCNyDfyWr8SDmNKP1r3PFa
         AcSg==
X-Forwarded-Encrypted: i=1; AL+hErFhpnSbWaaPM0+APqdjEoHtpEwgpA8p279xmi3+Dji/PU0CF8NHtF+ZSXOsFVaAiM5SyiIAHOC1SQum@vger.kernel.org
X-Gm-Message-State: AB4q+uElvTxonfEfwn0w1Ru07sxKXVqmADHhIeMIxyCXJnLIad+Pd96J
	wfhoDF+AP69DF+c2S4hP92yosScfERePTby5fI/NduGPrZvqbgVLiSGYujw+Hdo2vII=
X-Gm-Gg: AZFdTZcBp2hZd3sFEMoKzRCNmUrSO+8q8me5P13ronw1qW1IF2CWI0EF+J/D6V5hokl
	5Mo/lYt5/rpqDE0RRr5R21z900QghrENFaVUrgfrcNyp8xxEpE8fYM1Rmn9u3+N+cSh0HYFabSo
	HEj6ef2heyYcLr5kTw8yQxTmbyK9ZO4JM8RyUr9JbGTEguWa01c21nqxSkaIP/0ibxOp7RK8/qe
	2JqjMHN4+5eEYO7VF/tkTxOPcRyRJPFt6Nn0zON9wCnglXO59wyt2WD5n2zFpbrjINFDaqN7K8Y
	9Uy/via5G2FRquKpsKyZ7nhOU2vEDqN6rzl/jeigjUScOb8G8GN4583a+yIzBOFyWQkMmVkRFEC
	ZHDLJ40RDV+SVRTLNE5sF9+bQCF09eqrSs4kN8CUupzOSDCb0MwwayofWP6HVOG43GB6YFE35a3
	8X4avKP5Hx0WRmBe9kXwZ/dN3SPqTJsq9v9yuz+Z8hjH6yg0DyL8XWLjRk5anrCaz4aiB4bAC5/
	kFFHGU9AQpU4EBR8XaXL9I+j0qYRh3SNBWxOJNYEeXHlfHR8uCc3xeNdBGdVq6qlYVtw7QO9aaq
	brXzra9wCCjnf1L+HyK2YJnCGk7JYQk8UFsnjWf/xEVsBxiEW9IFPzFzI2xjT7ZeIsYyueKsShX
	K10RTgXlmnvgZWgDtG18a/9S8uTNG/JFjxBXClxzP/GPy08xZ10JESHWPh0maIdZd3vMXajjFz9
	bQpHozHSPXsRu3+h0HM2Y0thXCzQ==
X-Received: by 2002:a05:600d:6506:10b0:4bd:d5ad:8c5b with SMTP id 5b1f17b1804b1-4bdd5ad8d76mr195855695e9.2.1798506423066;
        Mon, 28 Dec 2026 17:07:03 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm161178355ad.56.2026.12.28.17.06.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:07:01 -0800 (PST)
Message-ID: <bbcccb2a-3267-49da-8c58-9f73dea95ec2@clyso.com>
Date: Tue, 29 Dec 2026 02:06:57 +0100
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
Subject: Re: [PATCH v2] ceph: validate file layout from MDS replies and cap
 grants
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <d729f10a-9715-42d5-8fd7-ec727a5b23ad@clyso.com>
 <20261225032205.1684143-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261225032205.1684143-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

Thanks for v2.  The pool id problem from v1 is fixed: with forged
layouts, a pool id of 0xffffffff is now ignored on an existing inode and
rejected on a new one.  But v2 introduces two regressions.

 > +		if (S_ISREG(mode)) {
 > +			struct ceph_file_layout layout;
 > +
 > +			ceph_file_layout_from_legacy(&layout, &info->layout);
 > +			if (!ceph_file_layout_is_valid(&layout) ||
 > +			    (u64)layout.pool_id > INT_MAX) {
[...]
 > +				return -EIO;

(I_NEW branch of ceph_fill_inode())

1) ceph_file_layout_is_valid() also requires stripe_unit and object_size
to be multiples of 64K.  Real files can break that rule.  When a data
object has no stored layout, "cephfs-data-scan scan_inodes" guesses
stripe_unit = object_size = size of the largest object, if that is a
power of two (src/tools/cephfs/DataScan.cc).

I wrote 4K at offset 0 and 4K at 8M, lost the metadata before the
backtrace was flushed, and recovered with cephfs-data-scan.  The file
comes back with

   stripe_unit=4096 stripe_count=1 object_size=4096

Without the patch it can be listed and read.  With v2, stat and open
fail with EIO, and so does "ls lost+found".

Such a layout does not cause a division by zero.  Could you reject only
the ones that do, in all three places?

	!layout.stripe_unit || !layout.stripe_count ||
	layout.object_size < layout.stripe_unit ||
	(u64)layout.pool_id > INT_MAX

2) The new -EIO can make a file disappear from its directory.
ceph_readdir_prepopulate() does

		if (ret < 0) {
			pr_err_client(cl, "badness on %p %llx.%llx\n", in,
				      ceph_vinop(in));
[...]
			err = ret;
			goto next_item;

and the next good entry overwrites err with the result of
splice_dentry().  The directory is then marked complete without the
rejected file.  With one bad layout among 40 files, the first ls shows 40
names and the second one 39, and stat of the file returns ENOENT, even
after the MDS sends a good layout again.  If the bad entry is the only
one, ls fails with EIO.

The overwritten err is an old bug, but a bad layout did not reach it
before this patch.  Counting the entry as skipped instead of setting err
fixes both cases here:

-			err = ret;
+			skipped++;
			goto next_item;

With both changes, the recovered files are accessible again, the all-zero,
zero-stripe and bad-pool layouts are still rejected, and ls keeps showing
all the names.

Thanks,
Xiubo
