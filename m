Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662357;
	b=10Akpi3eUvSpIGmWI6xEBSdmfFtQI0GyHX54lH3zDLv4OJtAtU5E4YmNTt0k1ui3l/Ey
	 HCsXXGqSm/dgnJ4h4PSXkeOgpFaDhi8YfcMPbf2SV4yDBLQJTq/BoL+azRiEmRIgbJA1G
	 SdhLjR+THaCm7nLaBvMMhWUaoqj3u/mPQ+yLtqTEZCiJYinbP2NztrJlQ9HwAssu73don
	 LZGUA7zQ0sq8zk0GVqvntLdPsxScn2DfAiZO/5ZXcHR5Ne3azqoIJVYXO23Jtgzv5YEv/
	 85c2cn+mdTmpk2HxTR6QWU6ieUjcCwaXe2/E9l6kk8qD/Nw4+FWRzjIGs8uIo3m1TjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
	b=0eYSnHnipbSFC0wSzZSnfrdreJbnsqEt2OE3Yi2BTq9a1Wk3extcbl1BUPCjL64RcAWA
	 +vZA7i7imU/EYALs47RvQ8rqP5bwmBRa35ophrQ4O+WdV4VxjXx4sI96lw7CPIgspzhUl
	 z0lfai4uAfBtzgjEX4ZsGcjbIcPdy5nbN3JdaXHCMkey7u2sAdW2mbTtcpuDVZdf6FkQk
	 mhgRfJwQ8Qz4fDSF/GQh1jLJb6QFGarJ2gucO3hMDNEcjsNtyyNloMp9fUXlN+guNEQrX
	 YrWkw9fN7DjwNNRxL+kiyk3fS26a59FtSFNiHDwfiWT/7IukXAWjI0xXsA6+ybrdZkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="m3IiV/Fh";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9301606A333
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 06:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9301606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m3IiV/Fh
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so20461715e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 22:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662355; x=1798267155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=m3IiV/Fh8CCb1B45yw6P7m/B7Osn3GKB3ESf2oNBsUNrJydzu9bYmnHchMrokz1EBv
         PMsupI43LFML9uhtDnspUz3RJS2AMZRAcC1r8Ynr9nINeyO0SXqfReEJSe4c2oxaTG7q
         VhhKBRKc7R23FG/CQF++OrG2SjvSnv58PJ9TjfrzKhiDb6HxpOX3NWPygjq9jOdfm7zO
         9HP9btTD/Ndxje85wwvYjRFFP46t9gV2y7UGfU7cu82/15kYuoLwReCVAYiJRgusLP9x
         q7g3OuOlE9JFFgZPXlYtqHkFcmevNF128oCAl2Bn1c6DEesS9axmmkUNsL8gP7IVFGh1
         QDWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662355; x=1798267155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=j9ZuVOq83r9UzlViYH8hy+cKJEOUuw5Nfq08tghojNPiElWo2VrPva7Wp5TU7RvM5q
         aK0OWBA4j6hlL2eBO291FOv2CF1ABb2Ixzjm0UAkFLYqupaKPKJ1YYdsKo1BdUcG6gT5
         lUiNVRhjMy5Ku7Ene9eYQ9KktK5qPfEruORzw9EXF/tUXSMhfhcEpY2OtJMSh1iXh28y
         VCr6WWIq4SwF2qHH61lNHAeTIybQQTl4fWu6kYfgmkkx2bzi7l5tCAhgIa4TZ4JkcarO
         1a1zLjv8rP9jPbpnE54ymXmrEgXoH09HOsHCeVeWNsf2O4fgpgbO2yfHNY2wHm3VCsOh
         rwRA==
X-Forwarded-Encrypted: i=1; AL+hErFCgwvkeJE3CUJQoz7L9YD3rIsML+fg2cv+ymPYFl+wAeDH4hOF/6WYQHK/mTrQkJ4ZlDsHgtp83jXk@vger.kernel.org
X-Gm-Message-State: AB4q+uE3k+mCpcw+CJP4/941gUCQBGgb+WnUT3LoX2eBufg3MnwLt6zg
	BoS6nv3rGFzfxx886IV5rWtjsUB04nZcGfOVrVGG6uhPcL+tTZT2jJeIGqXz8UFzRU4=
X-Gm-Gg: AZFdTZetIbdZSTze/tH8iKmOrkuN/UIwTJKpH1H/eZmA5SgXzTOD52otjCabiLeg4U/
	RUn1WWBYuRsIIvLn3p5wAKUc46Pkcnw5YNbD7+R4QG21pmAnKu6YoA3cDQTclV+qhCiXHVzpVoX
	HISdZAugDf8OKIM9U7TzeIPuJhTI2dYS9zaPfjhNtwmXvyc+e/dwkN+fyV0YEzH0a3yiIezA+0e
	v1fQtePMc8YQaBAaxJdrxY250BXnddRs9qc9GixIiAN35xRHHCvdkBVvknRD2wVObPOa/5M03Sc
	LP2Y9+QkmtIaX58DqpxBJOjwHUn5V9pODqakdE598N7caKldWDyTjpKMk0IMihBwOgnlrxjFwXb
	Ht8mN78ImwwGt1BgRqSblLpej0uN3S/ONnkUy/8ELEWcZLTpYqTYZR1NaOHWoYNNijL0iCRTGca
	KV3FBkigHrRd8D41wc4Li0W69UPM5ZZFECkCjuWTCYJrQln0LehuYCwDO8Lue4kEaaUsbeeIZXM
	fmEQNLdeA8vXojeCwWj7W/dKsAQDPZnYz+UReGe3gHvjdNasuny5gquQiD9Elnxt/GS1JnQ2Mal
	BiL2iw1QGgQit08NN3nxmgkYJpMjUF+KtrY+ai8IE5DezlpMR6ZMnDBKyMgDcs+6VDHFMvNKtWv
	MUNjd/+zgxIooy/r9sNwgqCiVaSk9TgVPIMXrvmBldB9w8LiO1jTrn29+u4BY/6fYwKat3nObV8
	yu9wsbMd/uSDCpKORYWKfOsYzNK8DQiA==
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr7846245e9.32.1797662355023;
        Fri, 18 Dec 2026 22:39:15 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51aadasm5217975ad.57.2026.12.18.22.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:39:14 -0800 (PST)
Message-ID: <5b0403a9-66a5-4b9c-8d87-3b2b2b69d12e@clyso.com>
Date: Sat, 19 Dec 2026 07:39:08 +0100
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
Subject: Re: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Chao

On Fri, Dec 18, 2026 at 12:05:34PM +0000, Chao Yu wrote:

 > In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
 > still 0, so jumping to out_req returns 0 without calling finish_open() or
 > finish_no_open().  This triggers the VFS warning
 > "->atomic_open() left file->f_path.dentry unset!" and returns -EIO 
instead
 > of -EPERM.

Reproduced on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN) with
a vstart cluster.  The child of an encrypted directory got a different
ceph.fscrypt.auth through libcephfs (another master key identifier, an
empty one, a 1-byte one, or an unknown cfa_version), then an uncached
open() from the kernel client.  The same happens with -ENOMEM injected
(failslab) into fscrypt_get_encryption_info() of the child.

Without the patch, every one of these gives:

   ceph: [...]: Inconsistent encryption context (parent ... child ...)
   ceph: ->atomic_open() left file->f_path.dentry unset!
   WARNING: fs/namei.c:4399 at atomic_open+0x32c/0x510

and open() fails with EIO.  The fscrypt.auth cases fail like this for
both a regular file and a directory.

With the patch, open() fails with EPERM and there is no WARNING. There
was no KASAN report in any run.
.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

