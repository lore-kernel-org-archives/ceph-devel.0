Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702240;
	b=s8NA2AK2QkUrDiBXtYsTumrAkenBBGTS6oYDOvOEYuwmA7SPAjFJjytiCyJWhp06WUAX
	 NCgxfr0W9vhNVqAXay399BPICZF8mC+cNFO9ISGhbJwM8b9v1sEo5SSvqHYb/XE1mjCaO
	 O+awiWVmCzLGyT2bJ8qz4jk6U7iphqqlY9IatarD4DP5Wtp2uIgDetlbqtdFElK8/CccO
	 DLpLyAxPKHlC5yOLKwobm/g5sQz7gdv96Wz6jarxU2SoXHFu0F/8bV4MXkFGah38Ortg8
	 Lr6Kw6i0CYfDl83kICPKOaMa9zIdth2gd4TIdZXnffwVeqokrHfcRYiAGTQ/3LEbf4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
	b=tRI8RDBeTeqJORU2KziYgcjdwT0kGKkxsSBHOhQzfv1MxknVNn2ewjz735aGYRLdC2fH
	 xta0dd5+2FSB02Ni5Gidjh1FaZrG0j1fzJEXdGmPa2hErZXWjrqiL5nNCWVmEDh2gzBxI
	 76Mz0O7qUAYKdT8R7+9JTLUwEyTTjuKAvdK4q9+gm4zNihQLW5XSJgabwhS6phkJu9JiX
	 DiLD3ec4dCvXkFr4q+Lrp/eFRhKAi682V6ekuqDkxVVkoyNyO0sXBFN7/dXPswIV+5lgA
	 2/jERBhrqiOSARQbY7dbocfJFKxNiaI/BbTjuIuiWuO611TwBf64V9856A8jKVjNUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nC9ucEOF;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69181606A333
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69181606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nC9ucEOF
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3bec8902627so3827841fa.1
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 09:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702238; x=1798307038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
        b=nC9ucEOFn93x3+4tr27dB+AFF1u23Fe5uY8UChhnwCjh3dVhhB7pQxzJl0F/O7ca1X
         aA7Ux17R7VlmPXGH/KxXy0OAnK7WYwzwUgm/rDbGQrpc7j3lprLnLZl3Wzll7MuobYLu
         xfVuPok8IHVeFi8WR/jROJn8cVryKE82p+M+tgS+rOqD+zEE+VGWBmIU/kBAIuM8fkQG
         VQUWvVjsv9BfQ4YRqjScOFltgWRT2OIVD20d+eRWbxMkKwdBM/Ss6gZ1W3+xLCfPemAl
         P4zAqS8iNdJbm1zQezbCIgbEn+l0/91jqnNm/Hi03nZiXJHEU1GMKioR5USQWOhnd5H/
         6GdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702238; x=1798307038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
        b=NeOle4GtmhJlIHQ1AY2nTlhFPuYNziqc+s3KCLy+PKDst2dyLAIki21+1jQMO29ctu
         d9Ilyp9u3S0M+Yp/Buk8ZcNEA4zDnHqWt6QtGlvwSVL/uErU2JRV58WBhndOiwJByXDB
         VgBVPXof9Y5lDIoNTW5Jm+O0FaoJiUe4b7UdJUGTbkzpl6tpMKM+y1c72jo11fbtMfUv
         nEUNcGcvziR6cjmQyeRoPi7Yg3xKMRraPZQryevNNQpAR/ktvLxkY0YI2tpRmFlYse6O
         wyd+gXblT4hlhtQWBrjOv7b1FKWbxi5m+C/McLrLLLJNJtArDOP4T/4TYqgijDdzZIf6
         QQhw==
X-Gm-Message-State: AB4q+uGgweok/D16C7rNmng48djRv70TsZOEIIA0Z9LKZwBJ4ktvzPCQ
	qk6df8B3x8tjGTCVM3DAjmcB/hY7r+UZmEwexViB4+kZZ+1+UUGb5mmF
X-Gm-Gg: AZFdTZfkctYtY4OHC18ZMobuZ2roil2wVjC84qPWRQu6E12I37x5k6qMZhUbamt7xPD
	ltLOkNoxmYhzeiERPU6jylRM1bXzzTuXot1/VEQlRv+NU2vQ0nWvEdQs7xmutDFiGjfJTZ5ufrq
	4YOEkB+lLP2LetNNalqzm1tbYQmElKUrw32ApJIbyKBhv4THUp+HQqWEAz9abu67Agl8pmcz8ti
	hvKAuWU4O4klkQedCJMCuH/wW2Rvkdk1+8E1ua6112vmbtChp8oruC9lz3yJqojZwcvOaKJ2tu5
	PY98tKNVMVUUrOnP5nf/15vPZLAoLtEIz98eMZmrSjGXc85cGVUz3Fci1FtabVbZfozyIlJgYYE
	H+1+LLJtkTF4Gw6wunyV5BaQLoIRyishQHkDa73VZOufh86849KXRuCpVWx+h31nKFdPsugxP1F
	gIBSpBrZblOVHHXc4RqRG6Md9MY+aUNuwZx13etrSG+J+KltJdfX22yJTANh8Y0wgPdEgmAaS+j
	VE08e7lgZfMmQLJAxT1zGeExmIxPVCRd+9bah6TpHT6w8gcy65RPqcsreB3wzkmjFvk9k2zcBzX
	i5j+oY1Ve1bPWcp8IXVCPonOtxH4rG04ZmBPMDDyyMelzVI=
X-Received: by 2002:a2e:be23:0:b0:3b0:2572:6516 with SMTP id 38308e7fff4ca-3be7c9be4f7mr4668521fa.6.1797702237859;
        Sat, 19 Dec 2026 09:43:57 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:43:56 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 0/2] rbd: two fixes for truncated watch/notify messages
Date: Sat, 19 Dec 2026 17:40:30 +0000
Message-Id: <20261219174032.61962-1-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Both rbd_watch_cb() and rbd_request_lock() decode a payload with
ceph_start_decoding() and then read through the struct without
consulting struct_len, relying on the peer (an OSD or another rbd
client) to send well-formed messages.  Every other
ceph_start_decoding() user in tree checks the length before using
the unsafe ceph_decode_* variants; these two sites are the outliers.

Found by code review.  Compile-tested on top of v7.4-rc7-350-g015013480955
(x86_64_defconfig + CONFIG_BLK_DEV_RBD=m).


Ali Doosti (2):
  rbd: validate NotifyMessage before decoding notify_op and client id
  rbd: validate ResponseMessage before decoding its result

 drivers/block/rbd.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

-- 
2.34.1

