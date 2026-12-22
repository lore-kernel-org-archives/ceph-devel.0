Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964478;
	b=w3Gi+DfZC6bNkS+XZMWBGGhJp4Waw8KQSu1jyrmZ3bsMDJmnVsSBpo+3RWWSr2Pm9H1A
	 yPXZMXGKr8zPaktxw3mRowUjzy3SbdPgNPThFHThEuIooXLSf8QitAb/6Uf99PI27XL8U
	 6GemqbcLfFA308AGUcbvVjSPBBZfAGv+s1KGOJ5O2kaZlJiDeWgYKBB+BiXwDlfHpCHDz
	 ToTkzAdhx8QcdozCllb4j61jvOadlew9nmYeu21rsVJUDQ2piAaIz8XS8pBUn9Zo0nBcV
	 kPLDx5dxjYzzCzom/HkCdDU4mz9YjtRsER6aE8wAP3GbMPCRGwxzAUQhAD/aRx0+O8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GKjAyMT21OKMH01mXA1jy/qRCGN6F2xeZckpz8SIxjM=;
	b=0L7Z5cDrLpzTFT4nqgU3H7y94LAqbUtGlplwBkRIF48SEzF74xrVaMCO4WDfrvivohQ2
	 oGUObluYppS+hpdTxoeM/E3plX7z1wsTtu/I6/Ei6dh/IBHMeCnoORVE7QpY/J6bh8WjC
	 bR8Qxj1Y7S+AldGwC8rD3q4POc6Wj5Uj8vsaJUEMJkZtNpVRxcCtf/i5yaQm4j3pw2q9e
	 QhivrXHzu5KfyIRIFYeX77Q6cf6/KvBtypM8wg5m8YgbEHQeekOZ1aYuEWoSCHgrJ/Pv0
	 kxfapLvhGLiyS2+5ZpUEQaTYbo5gSl3JO4Fyq/mXzwFVMuH6fUekaUNmaG6sMNk2bVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDNz+9N4;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64B7606A31A
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 18:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDNz+9N4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so6268375e9.2
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 10:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964476; x=1798569276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GKjAyMT21OKMH01mXA1jy/qRCGN6F2xeZckpz8SIxjM=;
        b=kDNz+9N43fQ0N58VVLNSDCNbIwDEg7C8isa0arqOPjavR52E9XrnXmx+zmrkqyFCSM
         RbygnItW8+xN6jPX6tslfgVQfzM96JFHXIHV2i2hz5WN+Z2hd68CqfVdbelqWU0n8scp
         rSWWr4MyZ9M9i/DS52jAuMgvsI5p2IYyzZClxM8y+ahWjAG0cPcr6U+CEXsUJJXhTdOb
         EQB0fKukLtJd+ren6uHWYSH1L0Cq9HPpM1cltFGKCjgK+/+Ao3PZiryJe9ozAlnS7Eod
         v5GetBR5TqcWCrUZ6Hzsr6TS1/3CMVlQj/jAn8Zw4+ccaCxuS7qED5ByvmQBbfjOrnlx
         DNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964476; x=1798569276;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKjAyMT21OKMH01mXA1jy/qRCGN6F2xeZckpz8SIxjM=;
        b=2nUamsEQHlrbSaHXIXTxikb2QUMuyqLzY4NE+TKrt7CPbRvKVxY+piRCc2bDbkjq+o
         /BhZsfn+9kwDTDOlOfunMINtaV2bYSM/jUbNy4hDMzrhuj1D/arRc3HDX3IdPbtBvM6k
         8LtneX7a78iEfYPbvaPVJNw1BoRl714bnhF0WA7wS1j3GC5GThd1z/TnITzptAlExpbx
         i02igL7HPHt8NdZn+fNjqkthItiTRTakabUPjY+bTcHYCkA8DcAdZQp3alD9Ef5C9h+P
         8TE/lcEG4zl8GkCugb7QQdCxCuacJRXmmDKE4NuoyjmdMchgDX9L6mD6BX9u9pgKvH/D
         1XNg==
X-Forwarded-Encrypted: i=1; AL+hErGQgC6OrdCkUC/c6XNMAe2Ab/UMZBAtxJP6us3bZjc1WGgVlIG0907mbU1Yjatfe/vCUkRypWiD+Cf3@vger.kernel.org
X-Gm-Message-State: AB4q+uEHJVvVWhrMS+4+ECDmpAiSHtLjgQLj4J5ilN0FXIy23ZU6IGl4
	WQOoSLCnIoDQvn5fp8u05LAq2DYvLb1JJrZeOoihcNa+iwQkjU/mFCg0
X-Gm-Gg: AZFdTZc2Nh79KQDHPi6abYPu67SQKKsu6kEiFQCyav0fkrbcejHVx7Wy/E/TKDRW/W2
	4+bIVf1zszYrV9xqYWGD9w2BBpi4zeVlI0WirD8YjBauVRG/9Jn4NCXWVGpV199hK2wSMZvXG7q
	CuTDmz94+IDnavyz3JVF84npCV2+aGg58NTMkkenQdyXKHBao+ZHFmyXByN4Ovne5JOQOFuMUp5
	kPOHvAX0XiNCSSyiCUeWP7m9MTPNIEbfAa+6kgKOcq2Z+Zv1dxIf7gfekBUPVR9bPnTFVXatcMK
	pi+R9Zu0eZASbvdToknxuVAGbWUqipJ+njuK5BgidhC5BEe41U4hQOvbOwADzBUx42Jb8kx3KM8
	Xj+S/VFzCKinNa/y5wvzc32odtkqqNCsayBGchpXPfM8OHdKaj9+L3TKRkJ4K17ZzNehK6YVFI9
	YaRl/qynR9BQP6woPbOrmHqkVt4GJHK9ZYsjbLVREcMkIlCFlLzBmWk/zNNZR0QCxS+sBMBczZF
	Vv5+WPcdybNXkjMLQG1xCGaIlTckaI8ol3LLuc461o+56mTCbdV4kp98aC5Qkf0FXMIBCrvTrbB
	5xlryPXvId/DeXm7sDyKeUttXQijveJlnOTOJbVWP263AJuI2TWBci8fUaZd2QjtMAB/7D06hJC
	TbJn0K/I0AG4z7CGtuGfJTZ5QPw==
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr57546655e9.20.1797964476123;
        Tue, 22 Dec 2026 10:34:36 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm253586565e9.15.2026.12.22.10.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:34:35 -0800 (PST)
Date: Tue, 22 Dec 2026 18:34:34 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] ceph: clamp the MDS reply result in the async
 callbacks
Message-ID: <20261222183434.26197968@pumpkin>
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 14:49:55 +0100
Max Kellermann <max.kellermann@ionos.com> wrote:

> The async unlink and create callbacks pass the server-controlled reply
> result to mapping_set_error() unchecked, so a bogus value from the MDS
> triggers the WARN in errseq_set().

If the value is likely to be bogus isn't it also likely to be something
other than a linux errno value?
IIRC they aren't even the same across all architectures.

David

> The first patch moves the errno
> range check of ceph_mdsc_wait_request() to a helper, the other two use
> it in the callbacks.
> 
> Max Kellermann (3):
>   ceph: move the MDS reply result clamp to a helper
>   ceph: clamp the MDS result in ceph_async_unlink_cb()
>   ceph: clamp the MDS result in ceph_async_create_cb()
> 
>  fs/ceph/dir.c        |  3 +--
>  fs/ceph/file.c       |  3 +--
>  fs/ceph/mds_client.c | 10 +---------
>  fs/ceph/mds_client.h | 14 ++++++++++++++
>  4 files changed, 17 insertions(+), 13 deletions(-)
> 

