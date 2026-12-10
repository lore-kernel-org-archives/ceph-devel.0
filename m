Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877967;
	b=coX3qVCr3smssaajF6Fd1zZGFIzpKeiMeopNvG+aPdHChagsb/+wg0NCp+JL6bbGxSnY
	 zcmzienAKEstKkR8HjoXN9WfMMMTH5UDXzLtzvSppoMkETuLZYMZej9gBO+MuLp1YB7Pi
	 yQ0xMdhevEVToDZ/GfeUPP2PPS1LlhVh2I8mZoZweQizxBe88mH6j17B/C3XKKueIvkV7
	 Sfqd5sry2zK0ogfN5k3x5ZFwKtzNKECi6aCBZjSvKiTG4F3Q+ZYPQ0CglXaj1W+JrpAgG
	 7P/8EAUrTH2JhgwbMrMthxi/Iuli7ScP+KGkKexzWS1N0ZpJrcuC3Cit2RXI9+duc9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
	b=mco4KteT/o+kpkoPEXxoUoSqIt86WsIXgKLvn9KlLeQB1Rl+5qJ9t/5ztLqH2WS6dJWL
	 1tckKPGuswUMg+s+MRVkMX+NJe34wvSendKnCS+cxhzgSn6dhmHsJy8Fkohi5dPfBrN+q
	 LrGj9uVvwkuH0zRq3SJpMLa1w7Xe7b+nrQYNdszweSzce8a7jQyxnM1tc70akHsQNQMhL
	 +UM5lYlHC++pUVH2/O9gU69Kk/5996KBETSR9wbIYhb7M9f0Ln3OKNurCiNmWqVMj9VJr
	 DpyLGG9oxd/DLB4q/0SBBwMyIN1sERJKM3E7MAaUKEZsK8RCSoAXVWUk1fqVINWS5sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVn+f9DH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1211B606A323
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 04:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1211B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVn+f9DH
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2077198a12.1
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 20:46:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796877965; cv=none;
        d=google.com; s=arc-20260327;
        b=D9hQFWjUi6vYSZH5VeMoojBEf6ma/2EmGCY7BqgzK2v+95uJVYk9nAKVxoB9FcJ4DV
         /JwRy99iZ0HKCu6qBNddvooz7jji4HjKWpyiLtobY6O9wFi+3viqtn/NDeXr8P/VifAY
         0PPjF6gKuSrLGtLAhmbiq/kmUvGbwDlqd45vuqaQXRIlAvglMCnCl05TbrcMHQqVp/c0
         J4bfB5SCYtQayCdHFukDhDEZQrgKAL/cQ5PhgJYxfKADO/nmVxVYR0W745Wg61iO3T3L
         YMCcsj536CmNZaRdwRO0KMoxP3vD96C6a8x0/Vxl1qETKzOXmxGi/bavSz8nmWjj2b09
         b4ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        fh=WqmxYc57hLivX8GhyaHLmzvYA8AEoAknk11YNvOkGYY=;
        b=HS9kG1uFax04oXzhVBR/HGgCIYFpYrBA9emd8AMObbwy2n/1Vp0WzBck0hGMrml4X+
         zUyVl3uxqM+2mmSuJSswEcWoGBnoOFVw8YOmAY3G6nrTdGMnzLkivN48WXSkkhTHMbhq
         bK0Cn6a5Fk+OOI3uRk/f3G72IIMO+a+9hJNSNvDAOHSunmq2rvJ5p3cz2cui/d0xRIZS
         ASR4L8Bx9pnGOgV+xdP881BSoaDQT6nU+mKE+HJz27vv77fCVCUcYaP6LjCov4HR5vJu
         7i47YSMq5nqUGySobHFp1GXGJ6jQIeVFGAOpLzUSA7A7D8KGyTa5mc70HBmA2g3J6xxb
         jsjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877965; x=1797482765; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        b=RVn+f9DHzdZK7T/krl9WImSJRDHokGVlLwTMND7HRR8MWzgx2OvE8u3z0KfzuGkKFL
         6poH3E8JE4kzJ338sK8QZW7hhSE9hLUDAk5SZTuhaZoXS3OktQSExFV1vR04EPdf0WqU
         VYo72QXEhWRkbJpQe4kqiy8yFxPZUzJURH4jsQqzuxtyT357S6YuantuJ8YeVNmS0hy6
         poJHF7lsPDXQNWJkQFPctiWbZONT03/eeIwpB7bHbNOxkUkAulK8OAnBRzJb5+LB6pqx
         Dj1n9SE6SVS4Zcm3sGxREQqT0Z4miMcyT29d23BmYp3mb1Jza2XdF4RHgrw1uyccMVJw
         twpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877965; x=1797482765;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        b=Yt/lK+QKS14pb70WVGr5WYLtLZDIuDjbYEaNWFmwxtPJetGTkVe0wLn711iyqpucZp
         baqf9Ghcusr6raliSqK71kEOjiCGdZNELUHY0LeUihbVwD+LV0ZCLbwKPF8YJLOequAX
         QPbvHbB+8XBaB/7KK5IVWVRMigsrpv76/IK0LrmVcqt/Gt1j1LYZ5TkKcoa91b/e9ysa
         gdMlFUritPqbfEEgKOp9BYpnqaVW4zTOp1bU2s9WloQSUeGjpMnmsUUC9iDmPFUYyrf+
         vDieDqpnPbu8cvKVsdJEEVsEnFRburYmzA4f88b1oDrmHXcM8F2hUkKpRbXvF1+b9CMM
         8Beg==
X-Forwarded-Encrypted: i=1; AL+hErEbf4pvas8OGNzpstesyiGAkTeHLZpCTQpMTWFEFnKMjQ3x382PZv70jvSu2yOVnRUSM3w2AAQly24C@vger.kernel.org
X-Gm-Message-State: AB4q+uG6HsHGG39AS8s1SPlcSpfa+LhQDdBb8j+CEkurRdvZP5NNP/A5
	gVxETNoLfRlM/pJNQyC3Oc8Wce4bfmiHucd47mcM//g8DJfNtxU1kv/F8cKikTbO0TR1BT6f0Cv
	6bes82A9lc3MWKAEAoLXEVcSjWSqzRgc=
X-Gm-Gg: AZFdTZeOuj/TRpIuZXkjqg3o8BPgHFDj/OqjJL9hX1gXr92vu+1OWHsu9fy6YTsMPeX
	IZBfsAWwaqjkZgKj9ueCG7X/bGQivub2Ae/ybKPUEV+8MgiR/74ZXst3Gc7mvZRxq+MITIPC7p3
	YL2w+OBchW11Vd1wOBwTq2mPHOv+Lye6LiPEnZvw4CPAVr9SGHdxuw4f5b9o2qKqje0dQsVY8FZ
	FYp+Sw9e6/Bd/yFFNrPXVKCiX3D/aqlSPCgJRbJ7AALAEfHUHXFgQgpfEeWL8D8OLhgoJ28TRMT
	QsldHZy0tmLCsktSrjjz2/PnVz712as3VlgVEZTFrekhhLTgZPooGztke+ugy65Kq19sD4Eizns
	Fj14cPS25Mw3YzEE3TZCH0JD/rqVaxNNRGYo=
X-Received: by 2002:a05:6402:548b:b0:6b9:c43d:893 with SMTP id
 4fb4d7f45d1cf-6be65fa10aemr2799690a12.35.1796877965191; Wed, 09 Dec 2026
 20:46:05 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com> <20261209195920.2815958-1-amarkuze@redhat.com>
In-Reply-To: <20261209195920.2815958-1-amarkuze@redhat.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Thu, 10 Dec 2026 11:45:53 +0700
X-Gm-Features: Aa3M54pBliY-yba7LNqzWHXIPRxdLSjSqnlcvVdp4LTxnu6X3Dhy7UqASrZbWZU
Message-ID: <CABjBT5UKgGJYnpE_6cXkVx2XMqrXH43zGO3bhA8C=Zwajq6C7A@mail.gmail.com>
Subject: Re: [PATCH] ceph: do not copy unset bytes into snapshot file handles
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 19:59:20 +0000, Alex Markuze wrote:
> Please zero-initialize the whole struct ceph_nfs_snapfh after the length
> check in ceph_encode_snapfh(), then populate the fields that apply.

Done in v2. It clears the whole handle with memset() after the length
check and only sets the fields that apply.

> That still encodes zero in the no-parent case, so please account for
> the NFSv4 upgrade behavior in v2.

The NFSv4 change is described in the v2 changelog. I tested the patch
with nfsd exporting CephFS.

I kept parent_ino at 0 when there is no parent. NFSv4 LOOKUP used to
return the inode number there, but the other callers have always got
0. An NFSv4 client already sees both values today because READDIR on
.snap returns 0 for a snapshot's top directory. With the patch the
handle changes once at the update and then stays the same.

v2: https://lore.kernel.org/all/20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com/

Thanks,
Anh
