Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118169;
	b=mls04S9urz1t320gEZ/Yuph6v4j8PLS2YZXzyTCE8uPqqYC8dTEg+LUVM6GI7AV2CdSx
	 C0Yt9tQe4Q+6IXIbU2DQbbyWvSxCHFin6mOT7ZnxGm/Es+zqr3IsfejFceO9ACst2yTQW
	 Y40TSydWqDM3yjv7w++zl5y0lur1v5uf34u1RHp3srZ1LbcmDRdqV52TSiulJ3ilpYOjA
	 bLNnLpgih5lKJPkD6ZTqVyVH+hxNJiWdAn/q0s2xELKacHRf5/YOrfn1n7dAWsWRoZWKc
	 qrhZMyVU+dwB0jVjuw2kyIr9ELNxHL2XXd1hmqAxlX42AwrqlzYtvQvRSOtZxogfmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+sP5+94ZItM32tyktEnE9BaYcJs5NuuV8xxvA0yDc5A=;
	b=w6xEw3OvyENw0DUZ1qyDqMpoMVZi2AdB0CQvs9zPT3Gn22jLnmYnMvlFIRg5SyQjfva0
	 Pnm/Zwo6HHU+m25/I7V1pT04BPkmxopZb01QhE5Wi3ufarqQx/6V4WhEJEmHNGu2Oo+NT
	 /uezGTT+WZAvOwLyFbn3IhLydNBDTec//VaabLA6wh6DUtDhVPgOXPfeG8xaVI+T4ZxsD
	 Il5v7SC/enVAdmRxHPpcBou/Q+MIDX/R2DFcvWwb09l8uxiEU9Ut75T52jAGXTbxCte8O
	 nfeGuoKtDW/1iPhENuuN78EDILr873CEL3keUSgH4PtaBPh9dwOXyYa3Id0Au9Cn3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nvpgD1AY;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CB0606A322
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CB0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nvpgD1AY
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1838750f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798118166; x=1798722966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sP5+94ZItM32tyktEnE9BaYcJs5NuuV8xxvA0yDc5A=;
        b=nvpgD1AYIbyrnRkDZ+25Q5TN5vp12VJYxrpx4K2OR5ulaLCVZ8mZHgVnQWQ96MMjSg
         CqQa3FVxXo5nYWCDb5Ckh7XAgUTqa8UWTi36XEd3jTbgSzwTnJeIzkVPropLeIsoJi4G
         dwA9I4YD1+8L2KQZoHqatBz1KM4zJ2hAJgBWG4ugBQ2chOEcEEn78uoT61sAqMDQ8EG9
         LzGsnFP5q7PEKEDBEwkG7ARUBoXMSA0Wj+OQ1nXlZNVAieQHQTaswpVWSCO/b37AKMFS
         HnxgSV6E1rhQAOIe/uCxu1lOjfGE9+LWfYJP/7erOrx1QMZzrTiuW5d645WWA1+YXZ/L
         KwlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118166; x=1798722966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sP5+94ZItM32tyktEnE9BaYcJs5NuuV8xxvA0yDc5A=;
        b=P4BvC5ELZO0T/o0HaerGfa7U+6L+wsVDnnQZamsXqFsHGy6cNMVaPopQaEw+Okgowy
         PJIkdfBLnBtLh/au24P0BU3jjTptJ4y+aRlK7A6a0FzxBh1jWM5ZmUreRT4CrURKE4Ec
         jPrZywzEsDNRZwRgCX8VwEsQ1ShGmjPwmD+D4mmfankgPA++QpYT1SGlQcq9vI1egAWc
         evPk2s5TxRc0JNWJe8Qa905mWC5RivF8xVPnHSrCrfwqdBkgqQ2RzED2J57kjmcbv996
         J5ifvhojj8h80ISuZ0FIHOeZQvn86wxv0AOAM7Q5aXN8p5bp35q+FrIczQQovb79zYNN
         qZTw==
X-Forwarded-Encrypted: i=1; AL+hErGdTvKiS0DeEXLfawedVeZp5AIv1Jp0s7BVWIwufP6UVdwRZs0GVvc6LdFQpr2UPHs0/K9oVqqwW0pP@vger.kernel.org
X-Gm-Message-State: AB4q+uFdRUnmtDWsikOCF7w7/numdH5IwFhrHf05vH38qyUb6MjyoUSc
	h413Pv1MwPVJ81fH/gc4Z2cjh0HSaln2VtEs1MRBgp1ATbh0PkNGSfw4XLk43k57WJc=
X-Gm-Gg: AZFdTZeJoMzZQLL9V1QA1V00lfkyaief1H7uxlefxx6oIGExBAOg6vFHTEa+eVX9cKV
	/j1yDQIfPvPWitjXRYY6NgHxPJ7kl8jkOzSTlIUJZi/XuS+9CJfvmZdp8MAPwEcPRV3uFKVzS+9
	rpf+QbUk2zVpd/Wu5+M4FURX3PjPSXtwNy+R9wY4lUqBcr1j0fRB0JGmRs87EBuIhLqhCbP3RIe
	Sipu5mDGqMWITfujvw4dCSm3MloaBI0J9G3YqmhOskZ4d306+aqUHgeB6huCw1uijz0YCZruorb
	s4cHXlrgQZpBa8OvLtTjSi2jwVFoJjaQIoKM1QFTPTMihR1Z9wXbxTt3icdwFRhvhtyULq2RiBN
	sOcsKA2Hu/0bklHnpZ3zQFcQJVtvpJ/RH9R3SsSP/FbrATKHAELvCifJ5ZHnQBZFVzQR0eBl18n
	VBlXp7cJxbx3JI3pUcgjAP8+PlNsEdrPQfbApGPC9TwmiGJqnMdPbDg8fEWrENyVmZter5ZxKm8
	ljiqDL4EONqQRa9FTZ1NzNuKM9Z81czy8AGaL3OJ0zLke5IFZ7ft7e3IjJwjcEWBf4WQcpjQaTF
	SgjB2/yTuILBtsmyVIyHzW/HJCtGNOq4Ea+QCUgk/eujocPVLmaV+ZdziePnNPRwR5s9LasXRzG
	+l21tb/rMeVn/8DIHjOymOwKwIOHalp9PTN3NW0k1PaDiG9YDAM1xga/+wQBKbTGCO48jGQ4U9O
	nUELdBXR7gXFJCHZ1jAs0naA58Dmei
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr160724335e9.33.1798118166585;
        Thu, 24 Dec 2026 05:16:06 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm28601054a91.12.2026.12.24.05.16.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:16:05 -0800 (PST)
Message-ID: <3ae31da2-8007-4699-a6ce-1b7456a87790@clyso.com>
Date: Thu, 24 Dec 2026 14:16:01 +0100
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
Subject: Re: [PATCH v2] ceph: skip alias lookup when trimming non-directory
 caps
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221125736.768025-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221125736.768025-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/21/26 1:57 PM, Max Kellermann wrote:
> drop_negative_children() only does anything for directories; for
> other inodes it returns true unconditionally.  The d_find_any_alias()
> and dput() pair around it is therefore pure overhead for regular
> files: an extra `i_lock`, a dget()/dput(), and a ceph_d_delete()
> check for zero-refcount dentries.
> 
> Only look up aliases for directories and prune other inodes
> directly.  d_prune_aliases() kills the same dentries either way.
> 
Hi Max,

Looks good to me.  I tested it on top of testing (52117d176e39) in a VM
with a vstart cluster (2 active MDS), base against patched, with the
trims driven by real MDS recalls ("ceph tell mds.X cache drop"):

- Per-inode comparison on a KASAN + lockdep kernel: regular files,
   symlink, fifo, socket, device node, and directories that are empty,
   have a negative child or have a positive child; with a valid dentry
   lease, without any alias, with hard links, with cached pages, and
   pinned by an open fd, O_PATH or inotify, plus an unlinked file.  All
   33 inodes that reached this branch gave the same result on both sides:
   pruned or not, CEPH_I_EVICT_ON_FINAL_IPUT_BIT, the reference count,
   the change of *remaining, and whether the cap was still held after
   the recall.
- 40s of create/read/mmap/link/rename/unlink/mkdir/rmdir from 10
   processes, with recalls and dentry/inode cache drops running all the
   time and sleeps injected around the pruning: file contents and
   directory listings correct, clean umount, no KASAN, lockdep or WARN
   report.
- Cost on a release kernel, trimming 40000 empty files, 20 rounds per
   side, alternating (median [min..max]):

                        base               patched
     alias pruning      1034 [819..1510]   838 [696..1367]     ns/inode
     whole trim         2546 [2304..3724]  2343 [2139..3254]   ns/cap

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

