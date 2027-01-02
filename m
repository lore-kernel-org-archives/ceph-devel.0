Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880675;
	b=fIv2tDWD9rZcl9cm4O1e3YVbrH9jwg0mSclaCy7s6+NZ9PTS/vq6fpL3ZDjYDMbEJbGZ
	 1wunV7hLihd60b5fJVgZrFAt8QQxBajzcEfB2XeJcg9tnRBjC317BQ5k4YF5oLvs0ZhRX
	 g8jfdRVTYDiygmxeygppnu4P0JmdPBthYihc8D9QCpDp/TtEzFDDdXzNF3erSIphjw6m+
	 wMBXE1Bh2dzQl37dtLxXsklSWYO/H/srdSec13TrD7d5jcwEdYhbdq+G6iHbpjx0NGNBJ
	 6uI+J15Tc8aFjXMECyywqvl88K7iyVRFw8jC6LG3b9NkC/0AG3hmtJ+3ov0zT8xHi2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uo/Oq7aVezGP+wA8zo3eF/roYCGByMVvIE8r14kSZ+c=;
	b=4yAPBuPquxvy4zmhEE1AOanCJ52/fDQGQ2tYf4XZLQoha5HxfuaF7zUhO3jnFLMW86qv
	 IFqdEB5KSauX4/vreRZLxL5L4x+f4zm4CRiPHuTfE4SUzsS9ou7H3hMc/AzOz2QqMTprc
	 Sk3f9LT7vgvHEB2gABf2H9ZN4FQ5xuk6GpNHqAGpgzDFwPdTOTfijY8FoCpX5nflrYjBg
	 ha3/RYAmqpn39m4gBf2s0RcIjhKIaxqEyJWerjad+lYIhqrZZBNdyYliX9aG8T1ID26C3
	 yskJAgXuaja1LWoGKgEH8/j9xmk+ZsZe/esjedgxY6VZWxth4ZJKWpFRFORDf0EGHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=L6EX3co9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F9B606A683
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 09:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F9B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=L6EX3co9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so4271354f8f.3
        for <ceph-devel@vger.kernel.org>; Sat, 02 Jan 2027 01:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798880672; x=1799485472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uo/Oq7aVezGP+wA8zo3eF/roYCGByMVvIE8r14kSZ+c=;
        b=L6EX3co9M0AVIrYSk1FmHPzrCXyVHYuFxXCIIdh5UqL9Cp6AIhBd7C3cORDwX8kb7x
         NF7uAeuncT6Vmap4AcRPtARhBhrIp8sFqa2Tro9+yjRLJPAd2PQxevGpr/PaKbmLyOv+
         AR3cp3JMVLdyEzl6eyJ/ZrewqJjs0dFq8PU4YB+5SNfMYuCUClzbk3XAqhDWSKsSgzHV
         DEOJrfXtSxQBwzleK2Ru/cQcS2RGap2Z3cuFcKpG+pgHNfilP2B8BBixIU9p03DogKdl
         K58rFBy/0JDFWOyhT7DOiS9RBEGt+9iEjVVsuU43j1/RF0qW2Fo3gxtIC5a3nXCoAYb7
         OlRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798880672; x=1799485472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uo/Oq7aVezGP+wA8zo3eF/roYCGByMVvIE8r14kSZ+c=;
        b=KUr/FupGhKvk1/QGqC8FKcZHAvKOJmhP/ZBa+zJJUjSbVF32EdwL+XDvPejrTYlGdQ
         H0p2LF2kp8auFlCevoR+0C0WQz9h6MtxdHqZg2gx4LSzEnMU7eEHwzNWX4Eu0WhGlUgT
         0aigO7L72bQZco3RjBHdH55LwBVSrMB79uy7SmqBgoW/5RI3pg0JPPS7YUKBzeUfhlzc
         XZImOmZN8jbbm8si53w2Ytp19u4xZ09gjQC+6G/zGUdGndx9UzLfXzimOhCaonHpo5j1
         7jUHmD2FNKByChXTzHJVzS92APE1J2tiL5hnlQvL/4RYMGxYya7aRiEGLE6ecU/Vn/fM
         35cA==
X-Forwarded-Encrypted: i=1; AL+hErG/XNmklCvT0vnBYccUv3bmj0ZZP4TbJlQBiM0o4nT+hrtrKAtHseQLkmuwaPiIgWCAnAp02mT/4Sfc@vger.kernel.org
X-Gm-Message-State: AB4q+uEabffuCzmtWLQM1CHofVDzswn/X9Wwa+a95kDTu0RHNrgmdtuL
	wxk8bLgRPBTrkqE19m6fXpf/NoRUw8sU5uv8BG8/ZYNsGbGnVe66KjKo1TbF/Gn1Vmc=
X-Gm-Gg: AZFdTZcX3fZTWJ7p9nwxFJTDa3PckUyZ93x10FhkahJkn1RKUQ0N9AZoM+AxGV584mn
	yYMZRZft2DVxJiU7C4oaYRPJ76RbT4q+wFQEOuSgQQKJ/FqffG26el5a8kB9du7CVkj7DUenJj3
	qJFy0eYC7oZFME3x0MCAOzBJWkFCWzVSuzAqCsdYROFb2D+T0krYybl7kbVo/2fK5I7X5t1Q7Ze
	1OwhegaPhFiCpCR8Fa1AhYkiZx4o5RJqXGl5JV5Yp1lCv7PZ5nEm6yY1y1MaTnwWs9n/AZEmWIh
	JNQgzA4RUsm42WQtgFHx9xadJXiY2tvLu1MP+HSKLTNftRZ7oU5hQantaPM/dot0Kk/rFO8hIqg
	1HzvADSZsBjV/juMT7zQCwC4ky1JLqmJ0uU+I/DexG0dwxJ3uOtBHPJG5mgHJJj6Zasm2VG75A+
	ZUSyaGk3F7xp3tQLKZgpsw/Jo+z5UdN20wAEuYaiqIz8COpfi4n0ktxpDF1Qer8Z7S1RgtTGcVd
	CoXHB8RnTXvrEo7oYpmqj9eV4idIaJTM+2xfyZnz+UDyGnu05CAqDoYTMKBMP/GMucPwUoaH5Li
	IFl0Q6Gts7xw8w6obq2vD05IDJDjU+FxcUck6iLdItNupeexC3JWjZqdgbVWeOLgaR+D/7Pm14N
	gy+2gmSSIDMFzjS4DkaSCVgoWYg==
X-Received: by 2002:a05:6000:18a3:b0:4f1:5b80:8264 with SMTP id ffacd0b85a97d-4f15b808429mr36721591f8f.27.1798880672326;
        Sat, 02 Jan 2027 01:04:32 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm84301827f8f.50.2027.01.02.01.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 01:04:31 -0800 (PST)
Message-ID: <a0b72fd8-2fed-4255-bf98-73e98dc8597a@clyso.com>
Date: Sat, 2 Jan 2027 10:04:23 +0100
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
Subject: Re: [PATCH] ceph: zero the holes that a partial write to an encrypted
 file reads
To: Zong Cao <zong.carry@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com>
 <20270102082503.3931785-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270102082503.3931785-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

Thanks for the review and the testing.  Both notes are right, I could
reproduce them on testing (bdf85c3de6e2) with Ceph main.

 > 1. Just above this hunk, when first && last, the second sparse-read op
 >    is initialized with the file offset last_pos and raw ci->i_truncate_size
 >    instead of object-relative values:
[...]
 >    (0/19 failures when combined with this patch).  I can send that as a
 >    separate follow-up patch if that works for you.

Yes, please send it, with

Fixes: 33a5f1709a44 ("ceph: add read/modify/write to ceph_sync_write")
Cc: stable@vger.kernel.org

It is worth its own patch: without either patch, a write over two blocks
that both have data already destroys the rest of the last block in every
object but the first.  Your change alone fixes that case, so the two
patches can go in independently.

I tested your two expressions, 20 tries each with a second client that has
the file open, and 20 with O_DIRECT.  Number of tries with wrong data, for
3000 bytes over two blocks that have data:

                                    my patch   and your change
   first object                          0           0
   second object, at 6M                 40           0
   third object, at 10M                 40           0
   stripe_unit=64K stripe_count=2,
     first object, at 128K              40           0
     second object, at 192K             40           0

So with a striped layout (inherited from a directory that is not encrypted)
it also happens in the first object.  That may be worth a line in the
commit message.

The truncate_size half is needed too.  I put the old content of an object
back after a truncate, so that the OSD had not seen the truncate yet, and
wrote over two blocks beyond that point.  With only the offset fixed, the
stale data came back in the last block, 8 of 8 tries in the second and in
the third object.  With both it is 0 of 8.

 > 2. Minor optional nit in ceph_fscrypt_rmw_block(): checking
 >    op->extent.sparse_ext[0].off != op->extent.offset ||
 >    op->extent.sparse_ext[0].len != CEPH_FSCRYPT_BLOCK_SIZE (rather than

Agreed, v2 will have it.  With an object that has only the last 100 bytes
of a block, v1 accepts the write and turns the block into garbage that
then reads without an error.  With your check the write fails with -EIO,
as a read of that block does.

Thanks,
Xiubo
