Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621900;
	b=4dX5YGKm4s31T3/OFzzWCHNtDigVdBDS8iixiSRplR99l4jQWKl1GjpO0k3hEHTQLKav
	 QlmSpw/fWWOSq34tcLjuHTLH4wS027sGp2ykB3GSld68ZxXCUeOEXVTy01VuGwHgGHjgV
	 EF9X9dmRpcP7EHaKD3u8mi9PZuOB2+GR01x/smiHFVE/QI0HdKRtH3SZnq+AI/kVd3z8/
	 J5B7IClz2r1gk85e+0DJ9pg7maaxTD0YmD3JgMhAhmeVoh8ge5hNtrKuhShy3rDKx9adj
	 SbpTo/KhfHr/GFqPf1JxSgiutu2Y3Pobfc9hAI88DuER590rfLDvgLZosz8g6aJk+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
	b=3wr3CojEh9d/EK3BVY4cbIc9m4I5yrQVKGYrQLjsz/SuDQcfwmGEeqmwIWsjd7269XGc
	 pmGZE7oSclUjbVnGvxxgoX3i7iwU665+i3Wq+U7tY4ECterW8HQcJvvcQnj+lrqpr3Xle
	 Ck6amHP1/RkbnW47NsvQra1tOh1jQBmHP8Kdmspj7BvIv9ka1L3vXoY/3rVgZPaK22QNF
	 2kab+F5QEFELCXnlMRoY7A3ykGuQtpkI3qMtgZd8S+NNWdS2oLZbpFn9LGJhQKrOXA6Vp
	 nJnjt4RtNn0kzX/fiUh3QnTIAesOLcxHhEM5Itoa+4jCIwx8637AqieHuSs735Syaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MNmzh1wC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0858606A682
	for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0858606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MNmzh1wC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3193516f8f.3
        for <ceph-devel@vger.kernel.org>; Wed, 30 Dec 2026 01:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798621898; x=1799226698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
        b=MNmzh1wCfOV2mXFUeyzPhCc9LEQqQLdYrdr4M1darhw8LPEHKvhtgbtQCrsbukWKQE
         3MeKmOpikIVAGZItHU8y66DlHeTYuryhNemnKVAGlMOD4AS4v3Yg92aMeUP6KiJDh76o
         135/a6IarF2T7BNHE0T5YM34qjM32suIx6GGis6mHBJX9/mUOF8U0cxXzY2xbOit4onu
         4k7OFXMmtDRcxWxAQL3zg4b6VvrfyodlUZa9hwqestYrJjLzikzT70UeUU6Jhxban4U4
         8VdbUqj/lU+bz+f0GLoeipHxcb01qEkIBbsYKAzg+f4iNj41ep+eYmgnNTkd6ScXtqw1
         Owag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621898; x=1799226698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
        b=tJJra2S/p9k8M9jFszzvlTu53pv5LmyNy5NS2MvpBWm6RrGqsI9Vj7KqVmQW3mx5NZ
         hqP3682wcSZHOPsRm83aIgTM/J3V7PKP+om0kvn/0XumA7r4i2wWOLasWR2QYbq0svHV
         h8xgocrF3Ffp2QXuu7KubNhc7Fl37gjhDX8HH+GeZhuQROJGI9xo7c6f4wz5hVXD+Xqo
         +7hnuMRBPqFbXv2/gxcT5Rb0WHvps8XsUFHGrjjlia7uG+2xbE86cJwTPIPrfFGJJMpg
         r+FfSOuC9L6kS/YdGK4q+2FxQzXV9Q+3hRj9ca1Z8mSQkt3pQ2EhHW1l+Nv9aIPHZG+N
         aUrQ==
X-Forwarded-Encrypted: i=1; AL+hErGLZHhu54AWkM2qybWshGGN8b4AnTZ18jqt6y9fJhMZc3od8/Q1tFYXroZGYT2EXbTWkOUqiuUezHmA@vger.kernel.org
X-Gm-Message-State: AB4q+uEHE5492xQkqyIJWmFmo6NaBiAT4BUHh5JWcN8P2NV2xsTUJ5ZK
	ltAGBFkOlZ1YV7lFs5JePuS8YE51d4eit8HwrwkvITXe8gXxNNWKSAKOrjNUifSZLdk=
X-Gm-Gg: AZFdTZdiwMZmsWbsElT6w/9W+RtqFx1vJXcOBA/huxKi9Cz+XrpPkEIYEApbNUIFRVf
	yMvadhVmDHDgAak+q1ugUgbrwkuDGN+TdtEW7eb6jV9ZvuCwS9Rx3MAfO8VhO/Uotf6I5gPSoYt
	ljCxlQ+1H6kHfyQbc9ebom6q2WB/wGv0B0kA0OEMlV3bY3/ifFLghrKE5nu/CxP2ZARZTC5KcZs
	EVkEaru+ozawH/AO8WQNCodCMT+wml3xkMGryAEKvBLm1T71O6vBpORYo+3HPHv25XhnTwade7C
	f0s51XtAEo7/+1jB0cxueLRVR/UbWCRi1enf3CtN4bq1UDwS89tLf1JdABGusM8ATIuj+uBvbte
	RWFQxkI1d2nVUTv/tL23gqHmwLP+nOIHMEpXNF5HGG9nVzABUaEv2/nrt6xm8O1OyEUXTrLHc2X
	XBi5oQq1SFdKjCP1sMObyd5SbofIAq0Jl5P5ojvG6qLj01D7erMKtQFjlvsg0ovaDP7+mFIsM2k
	KCJ9cXZ3shItEf0Xg7VvlI6zV685vtBV9Mfjy27Pi0Of3vEUOumpARbkaMWyqAqysTWdxzXbsSw
	DxeIl1rvBstx7NjjRwbyzWmo24ELazXZ5kbK0gCFT+vTJWO7AuI9ZoUAxDnioI69W6Ly1eEejYK
	y4G5AHEQD7d/gR9ul0Mo6qoyggK6zYPWK5tVnjJO0OgJtGEP9ifeU
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr350524315e9.4.1798621897882;
        Wed, 30 Dec 2026 01:11:37 -0800 (PST)
Received: from [192.168.1.5] ([223.64.40.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm36162127a91.6.2026.12.30.01.11.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:11:36 -0800 (PST)
Message-ID: <62f4ec6a-af36-4b75-9080-cdd102f97b65@clyso.com>
Date: Wed, 30 Dec 2026 10:09:17 +0100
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
Subject: Re: [PATCH] ceph: don't treat every LSM as one that uses security
 xattrs
To: Paul Moore <paul@paul-moore.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhipeng Li <qiuxinyidian@gmail.com>
References: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
 <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Paul,

 > Aside from the fact that there are other LSMs beyond SELinux and Smack
 > that rely on xattrs, we try very hard to abstract away individual LSM
 > details in the LSM framework, and I'm not sure this is a case where we
 > want to add an exception.  I'd much rather see us add a LSM API to ask
 > the framework if there are any LSMs that are enabled which use xattrs,
 > something like the following:
 >
 >  bool security_inode_xattrs_used(void)
 >  {
 >    return (blob_sizes.lbs_xattr_count > 0);
 >  }

Agreed, ceph should not know the names of LSMs. I'll move this into the
LSM framework in v2.

I don't think lbs_xattr_count is the right thing to test, though. It
counts the xattrs that LSMs may add when an inode is created, and EVM and
the BPF LSM set it too. EVM is LSM_ORDER_LAST, so with CONFIG_EVM=y it is
set whatever "lsm=" says. Booting a 7.4-rc2 based kernel that has
CONFIG_EVM=y with lsm.debug gives:

   lsm=            blob(xattr) count
   capability      1
   landlock        1
   bpf             9
   selinux         9

So the helper would always return true on such a kernel, and "ls -l"
would stay as slow as it is now.

What ceph needs to know is narrower: does an enabled LSM read an xattr of
the inode in d_instantiate()? Ceph calls d_splice_alias() while it handles
an MDS reply, and a getxattr that has to ask the MDS from there deadlocks.
LSMs that read xattrs at other times are not a problem.

In the tree only SELinux and Smack do that. EVM has no d_instantiate hook.
The BPF LSM registers every hook, so looking for a registered hook would
not work either, but its d_instantiate hook is not sleepable and
bpf_get_dentry_xattr() is KF_SLEEPABLE, so a BPF program can't read an
xattr there.

Would a flag that the LSM sets itself be OK for you? For example:

   /* the LSM reads inode xattrs in its d_instantiate hook */
   #define LSM_FLAG_INSTANTIATE_XATTR	BIT(2)

set in DEFINE_LSM() of SELinux and Smack, collected from the enabled LSMs
at boot, and

   bool security_d_instantiate_xattr(void);

for the filesystems. I'm open to other names, or to another place for the
flag.

Thanks,
Xiubo
