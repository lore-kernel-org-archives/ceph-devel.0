Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930469;
	b=EHYQ6ExWJg2/av2cVTJDe8f87cDNd9DMMQ6DvOpIovzj2vxIjnCq1rJQckNExtpl5wmg
	 7qVZ2sCJBc9SOlvOOAxkuvY6EHTnKgIvLPMatHeMoPNjhGTTc+yCYmSrUCWESu4jI2mo+
	 9jp3dHYc8gREdIFIpxfFZM+uDbb+OJJ1lEek2h05UUmqHqMKKG+DYz4r448Ks3y5vGchF
	 c3dfgsJy8E+7yncpbWl0naFtqrW98ekZ1R53slAC/zyAqD3mDqSBkq4uvAXV9nyqGKzoT
	 ZpN+BhwK9JnPHfl7EIDsidUyc7cmx7A5mmr8qGQmuxmXQoM8Ep2+QHX5Sc6d3Qa32DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930469;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
	b=rfWs51ehc3F2YRas8ViDBKPKvZYzJ0mIpswwrYC8OztF6sL2R4W8hIBfSxk42DjsCCOD
	 sziZ2hz+cfNXd3cNp7dwFSbt9uyT14/PTJ+KrmljR3B94+RZnIRUC6au+LpQbueLsIfGq
	 DxJ91WpANvNVNYkV56Du0oMY5ofHPA2OeA4itgZ4npeX39xUtIt+EtBaBTVmNqZLW5qag
	 jZ1hYFF6XfzADcLet3GQQCd2mCmZjFqxCusJ10ZcINZsQPDCbkICyvf9OmEfYC1k1jbXS
	 FInAjnrFx4fVZWfbB5obQxRczsMY9JncsqycqwaOwQ8b0DDU9thD+nKjKhmSpy54U5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZY+2eNhz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bFTew66z;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CEF606A329
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 19:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CEF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZY+2eNhz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bFTew66z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796930469;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
	b=ZY+2eNhzAJfVKV1c8kdjViADYPuBlGYKXUynCOY4NiB9QZcgf1lObHiFCVSVLEQisvfijS
	qHamIVvwGnFJtfpyVdTQMn1oukSzxPssOkSD3Sgm2aG8R63fmQaMDEcrSwUz3/K+h2pWHY
	v2Kc+T7grTuI/EurlTYJW7p3OBFy85k=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-wdq1zW8gO4CrZP18CxWaHQ-1; Thu, 10 Dec 2026 19:21:05 +0000
X-MC-Unique: wdq1zW8gO4CrZP18CxWaHQ-1
X-Mimecast-MFC-AGG-ID: wdq1zW8gO4CrZP18CxWaHQ_1796930465
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so1003491cf.0
        for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 11:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796930465; x=1797535265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
        b=bFTew66zsFDvpIGDicFO3xYKltuIB2orRTNpbkLy8eYoDq1C4Epc/9G0Uf/NYoYiwq
         GEKuSxZkANALOyoRMwwk1Hmkf6ukcyV6B2lQ6SkU5co13YekM3vlCgOWq0Rm1z3TCgkq
         ivGYuJkvMissqutAJ6z1U2fxDLlZZeCjKRm6bY24gSrmT2xCfCOPxJ6Ux8IZSX09A/Pd
         iOuaggFWrWuTZW8wGbeXUjh06DlZi4XF6QOnEpfPbilmFpQtWBpTMSutA0CtiHgOfavO
         byge6Ycm4EjS7vTFTzVt4bXNFHtSO0vMINebrPgu0OodP8T4SbY7+YGLBkl6Qya9fQTf
         V1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930465; x=1797535265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
        b=x4KvTzVnBJylM9UJd8GqMG7IBPxwDRA4bjgHFaZvCfDfXcODuHveGC50FIgFrutOFQ
         wDjz4DyuzDYYnM9S/4BKMJb8MuTmdiZLOMv1g/j3ry50qGdjS97nB+o5sqtMWj3+kbkj
         VmrBu6uIoU34ZY6YxezRtPnyG+eQ9yKxGvH+o2O4l4QjjW2hd1zZtp3/qk0xGMQaxVpd
         24Ypa+4xgt1ZI+Pf+PwKynB3+8ssp4w8qpiKCgIl6oFCTUy8YrXwOwzFwHjjXaCs2VEG
         rFREyrkbc0S33DyPmMbTxWo3KYjdpSajUhkvwnK+2fUNzRhKg+iDlbYVUcxdcMePJ4s/
         qeQg==
X-Forwarded-Encrypted: i=1; AL+hErEpjVXOpNtXnDU0vpVnNuyetsuMY+xCwFB9RRHClEyORyqyYiQSrOxZTodlLLiDzgwoyH579a/U1dru@vger.kernel.org
X-Gm-Message-State: APuU4Z9QmvwRYG7/+r0GpYG8L0wD4Bp+oC8se2h5WxG2rtjy2LxK2uyt
	2oTEn0Z2kOLNATRpzuNMv28jWLzpul4wiX4irkVXtQG6DUfQzKWDReCbP62lzFC561q+w+owuyS
	gQzLs3qccTX+17vW1CcXF6vvLXmAvUfQ8Rn1i3fy/dBykp2NZjDenJx52Sdkt/g0=
X-Gm-Gg: AZFdTZefswnLtU9nIaQIspOL2taTPwDitTgi834MLLD8t67am9INN8kJGpMxFLnKByi
	0QmVaTSsAGwbq6yXj4fFNofIJiTDUPFBU1RCaEOyCifURr4dQxPNFXw9BGQfQbHYregiTpAP+7Z
	1UPT9ySOvg40TbORTjBK2x4W5NvOrRR/QVQEgc7ubfDQk4rPpYYyzw6upeFntPjGO8yYqXkgn8J
	tvbacxXRtSIIU6wZjlTZdIr8OJxYPM7wY+9H8MdsDHCqRNUAWXNcQ/yDiPJocF1pFHXqTpQx5Tz
	JHFsfIUU9u0DxAkUQdiT+nmWqdIGRQqIeLMcRMJve5roQ7Vi3klv4CQPyE0HWC49sHGoA2mpqeU
	leYYRnjR47c4abrvozGmeavOhzhgd73LcryVLzxyWiTwpbRWrWKq4RZUNgFYRUcz+4cjkFjkRbm
	NXfdrb50GomxOsdPWK4Uy3bzjwmwaJjIJTX/Vy4HOHCW8kyxD8PBsmCBDGK0r0kEt5GrrUgoqqu
	rK/PE1duGHe3jgCXgL5oULuViAdluq0XaNrrx0fdFxqbEmzXPxw
X-Received: by 2002:ac8:5e0c:0:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-55e990b4028mr11056591cf.27.1796930465132;
        Thu, 10 Dec 2026 11:21:05 -0800 (PST)
X-Received: by 2002:ac8:5e0c:0:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-55e990b4028mr11056271cf.27.1796930464662;
        Thu, 10 Dec 2026 11:21:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ec37f9sm2042126d6.23.2026.12.10.11.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:21:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	=?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Subject: Re: [PATCH v2 0/4] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Thu, 10 Dec 2026 19:20:56 +0000
Message-Id: <20261210192056.3122524-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
References: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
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

In patch 2, if allocating the cap message fails, __cap_delay_requeue_front()
puts the inode back at the head of the delayed-cap list with CEPH_I_FLUSH
set. The current scan can pick that inode again, rather than retrying it
on the next pass as the commit message describes. If allocation keeps
failing, other inodes that are due for a cap check can be left waiting.

I'd keep the forced update pending but defer that inode's retry to the
next pass. That way this pass can continue with the other inodes.

Thanks,
Alex
