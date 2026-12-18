Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622837;
	b=4hFQRTp9L7wnrDiTQyfVk4NPslHOcL7iWwuKh0yaxEJ2yVp5aeuwh6fTj9tsjiP7PDws
	 vchkFADdVLJXnKrBCoFlH7hv7Jvypi7vRCYq2aUlFhXqFG2HxAYOs9enxP9EaYW+ck39C
	 hfobELvqbpvSbNYc8O+3zOn3nG/Ez1eVKDB/kc2zcSEFiYxmv1J09AeOX4Gs1kBS2ihCC
	 FKUcRrWKyAyb6O0Ui33jyNCkQISc8pgHNYZN+09kBTee3+5l6AGSxAfT4xWOOyqxjq3bB
	 mweeDlYj1qZ9reRI7uqjF5JSR5nTdmVbBbNYdepJ/TS6n9EbyeacmDVb3NUXaW6R/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622837;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
	b=0muHVuKkfqLJHfUvnqFVt6HqtgZqgH5psAc/pZNo56q3CJitov/EYZAWJ6Lv10qqTEYe
	 AHzcHyq7Wd1R5Nes/zCE5AyytSPHR37HUFFdFCD3Xq2z6iYGaScUnWjxuTUmBUDbK4KEz
	 KO4Z5TPLHnavecenNBDQEtHGZDeKtCFB4FyWS7LpVnmi4kPicT7FR6CqzWDcAgM80CSqQ
	 S3nv2ReW2sjRZWc2SLq2oL1c0crGoaOywS69JncNrJ73VUEdv620A+DVsURj2AwZNvzje
	 eCb9wlsGg5ey94j2Xji8lk+yExohjY0vzzhQbR6xzdYdC1aAdcrH7JC85vqAEMAKnOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UfGicRjG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="P9GKwt/V";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951AC606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 19:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UfGicRjG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P9GKwt/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622835;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
	b=UfGicRjG2qCicqyWoj0XPvheG02/D6yuzrsX558Krn47omaH/TqrcWDg9OVl1pkpYBaDP0
	s+Ukzg0TCqt2rq3n0rPWC34lDD0DqNonn+ittkobx0piE1OK4UFbfvz+npnwnVz3c3jJ27
	NVwNPHAf+qshVaLT8VwG7aTHue9fgTM=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691-WsE-_LF1OJ-v8HuVkTtH2w-1; Fri, 18 Dec 2026 19:40:33 +0000
X-MC-Unique: WsE-_LF1OJ-v8HuVkTtH2w-1
X-Mimecast-MFC-AGG-ID: WsE-_LF1OJ-v8HuVkTtH2w_1797622832
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55f07466aaso228420966b.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622832; x=1798227632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
        b=P9GKwt/VUJpMiGR7ZVfqEeNwXGy3qFobQPHUQebYIpeqzy61fqylOJuClNbbJIJluD
         SxtSd0s52U0lzuDbA/hWa+fwXtQLPImnMHR6sMwPkhR7paySzTI6ZslDa6r9gKKoY99L
         6ch5zL8vLzJNtoDJD1uUy+cPY5BQcxKfxI6/TqWlSyTSCufpbE9+evqjBmK9/djZ/bpD
         Dhrb7SeF7NI7SL8GqlSTzF0jd1jDRGM+6GjUC75c1mfi+jhRazpJ1w0zhQUE8GSICKq4
         kXAmXyT+xepozC0tzI+XAqNa2lldL9uYj8DXXugqvpG25MH1rN5UKemSghC1i4ptqqgk
         jAjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622832; x=1798227632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
        b=jBHkHShUq5Ustnkm3hUPC/2T0MmXRv9R7u9bvXYliLBl0fKd5JGXll3ihCcgCI59WJ
         NyuZsU1LCXCTvjfEld15WFrwCF1tyU3ZK2+Vz8LA6xwAoc17lrzz63eBYu9k/FeJCTf0
         Bj6VQJsi9wYzUxOjaA+LE7mizWfb20Y/QCxv2iGbgOxIG0T9On9dVWGwJ9zW2EBrRT+2
         PKaCbaiPWgUO+JJS+NYNVU97YM8qZWqIAovG1Ph9rbrFgxhjsjHqzm6F4DrngiB4ZLuO
         HjahK+wCfjVh0MaTM3lwPA3PjPBCLY/ChlBnzz4kr/CUDQLvD48cwYZi1wGuZdSYwh8G
         hqoA==
X-Forwarded-Encrypted: i=1; AL+hErHaaEDMmknOL1w7p6XckEisNyeC5DCkkHXUdpLfXbRadmXXk1cA/tl/4n9yQjliagmyjeU6Fogweo4H@vger.kernel.org
X-Gm-Message-State: AB4q+uEjLakvfb7DJUjeUUrFmPU/lEqbq1i5qTtQiVHiellYtWULkRDZ
	aRL91iz/FukGhJ+5inbWLuDIAPyfQaE7TdQyoWuTTOfSM373AOcm7xOuk8XaZbWUDZDOb1OUyz+
	6S9FkWDGQ6piCMBlheyin0tktoX9K3hgQzK83FCEI2cNSD4f+PvVq+6Ln0nrEMR8=
X-Gm-Gg: AZFdTZc3UVVTOPKPq17wACP6kt+kp4JpIroFg0v53eldyz/ERawK9ivaGF8+CQQ9SaS
	5Cut7Orp8Dp/pYnJrzl99zCbixGxqGpcraQN1WHGHFlLhevgFGfzFJF/xhzL2N4VAWZFdDoNOp6
	6F92ITbCCmDCJ57SnFzdXhVPoCACmJtj2P0QDaolr/gEdrPt7g8zBvi/YRAT2oPjwJHW9KVH9jI
	oEegc6Dv2Jk7gqh7uWtwv35ckYROYK7gBUjXwzfBaWCuTO4T/QL8IatvhGJVmAdNU4ngD8e4FUP
	40C8eqlEMcQ4OEEP/8ruNZsdKh5y7E7knNcCFe78juJnAO8SU5aN1EnK3iuCYEs/7Xb8Pd//7Kv
	6qFX+ZOPhpEqCh69KRx/aftXsk+P5TJCgv25QOUFA9urbHzpDO2bL2VKjM/gdZZchdDD9Wr93Se
	Fd11G5sicNcdPIb94bvBqWrUZr2NN7D+dN+3195H6hTpCCtVf3/8T5TWAmdDbKdYPRbbVX4gCoz
	crvm//ZvjVjSJMBMWZCCUm9G1cMj+yO/hpSwSyZslbYn7ghBIrLQqC90ZwMZ5o=
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr469535566b.10.1797622832378;
        Fri, 18 Dec 2026 11:40:32 -0800 (PST)
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr469534766b.10.1797622832027;
        Fri, 18 Dec 2026 11:40:32 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e934f3sm280041866b.21.2026.12.18.11.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:40:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	patrick.begou@univ-grenoble-alpes.fr
Subject: Re: [PATCH v3 0/4] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Fri, 18 Dec 2026 19:40:29 +0000
Message-Id: <20261218194029.4056142-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
References: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Xiubo,

In patch 2, __kick_flushing_caps() clears CEPH_I_KICK_FLUSH and drops
i_ceph_lock before __send_cap() allocates the retry message. The send
bit only serializes senders that have already allocated a message.

Suppose an xattr flush T1 fails allocation. While its retry is still
allocating, a local chmod followed by fsync() can send T2 with only
AUTH_EXCL dirty. The MDS can ack T2 without ever seeing the xattr.
handle_cap_flush_ack() removes both entries, so fsync() can succeed.
If T1's retry allocation then fails, the next kick has no T1 to resend.

Please block newer auth-cap messages from passing a prepared flush
before dropping i_ceph_lock, both on the initial send and during a
kick. Keep them queued behind it on allocation failure until the older
flush has been queued to the connection.

Thanks,
Alex
