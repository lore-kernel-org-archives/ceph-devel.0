Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341226;
	b=evHwnYG57Ttrw/QOw0Jq266p/ai9XHyFk5+5owUyoIyCcT3WVl4+ea0IMicq2TlRx8cm
	 8JuY9umvnrvNWSc2tHrrUz0+HdB3dSrIDM/Arca2EQ72rkqxPgsmWdVUjHzIDeSDroX8V
	 lUPFUKZnINlQi8JmZQWrrTIqeb/xvAepv08gXcIKfdg6e0vQDZr66L1GM6N7IKa0Up3yD
	 dGIkWLBOKeYKKycIB4cqk+FRcaq2F/NNtSw/uT6bM2Hw/8GeVrpVhxXFQnbyBqXt63Brr
	 bZENz5MLP1gUUBdeOkd8oWkoTn4OT/UEMc7LNCD9vXJVo3tmBZzfDADyilwHEcF+spg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341226;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BrPFbVk4XDEWYgqrAcGI0ckOLyJxTN7QwRYPvUjv96I=;
	b=ZVLjqClrh3O80bzyy1tv43nxIfEnM+vPCHddr9gNuuMHSqxYMRtq+gOjGvQAsfEMNDqK
	 EOfTy3+FiJMwnk4t/YMr86m01D5gpcOQaKmtL2Y9J5tERu06Wjoi2Ie7V69DLasCNH4PA
	 T4TuJJ6VruRKF6iP73j6dXO34FUftvQvs0EuDV7K+JxjLe9e4UWCADW6THBBTfQ3/EmKm
	 d5wbDUqAiLNuIXzqJyToIhc2gl2DHvzE/6NvXr72Cvql2dmZt+hCyIqv/RX2suksNpffX
	 JU2SQFMuadFnpjtq+FGHvwAoZX8N2RNlpsBu58hPFzGP7XgGlTNTDiWU5KrXtM87oGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0bDQAv1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Micr9OU4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FFF606A327
	for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FFF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0bDQAv1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Micr9OU4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BrPFbVk4XDEWYgqrAcGI0ckOLyJxTN7QwRYPvUjv96I=;
	b=a0bDQAv1+AUdQokf6KDdl3FKHrLJniAiZXk5QzJ8Blz1TiYlT3MWkqALy+SHSbgDgxJE2E
	P4GqEWE5nr4PB/nfVXPDDn64WIhAcri7stLw01hw8iXJPiUVQ7zZ5e6QjVS8UTCZrep73t
	Kv+caNtflovkDSArRNT/JkxKDStdsN4=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-215-_jO-DOCcNiWZhwGBpaBLBQ-1; Tue, 15 Dec 2026 13:27:03 +0000
X-MC-Unique: _jO-DOCcNiWZhwGBpaBLBQ-1
X-Mimecast-MFC-AGG-ID: _jO-DOCcNiWZhwGBpaBLBQ_1797341222
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c558d0d3417so76416566b.3
        for <ceph-devel@vger.kernel.org>; Tue, 15 Dec 2026 05:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341222; x=1797946022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrPFbVk4XDEWYgqrAcGI0ckOLyJxTN7QwRYPvUjv96I=;
        b=Micr9OU49XpVC8X+lqrzP75aEiU+EEh1WaVQ00iKKfByqRlQVJo7hSPIqHJp064xlc
         ty5era9LvuFfpw7e6zyW+SddvUlYE0VTYgKoVgZmbyOle0nw8qFYiRRY0kkmM0dQbXPA
         4GiK5YmdK6ZPreMl2PXGmV14cRLaDWHCkQE05PHpe99YGSMr4dK4NViRdg6LeNQuU2/0
         Ugc5jAgvRV+GJA4uB+g7OjDpl+lH6YKnHVmbv1jpOA9j4kQQ5D0ZqDHSgxkyoO6yzdiX
         2eWUpmr4lBBGGJrHQ2KvZtItQvXwGtbe6L/nnezzUHcTFmqKapUC6SpCYqANJ/4dNqTq
         q9Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341222; x=1797946022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BrPFbVk4XDEWYgqrAcGI0ckOLyJxTN7QwRYPvUjv96I=;
        b=QWAfuqWRb0Vfk2b/DktZs7T9A6ZGYB7/H3pO0F+68Z/pF6S0UradiRZn2WxU41tPNP
         5rZxBNyx/FZy3pV2jIDTwfTVZjsXVfHTlwaModc4jJfi9O1teQ6/XCCP8iL7+rsgruFF
         AGiKUHEZCjFOMcIuYXeYRpo7m28dv7cTPHEcAdXQ7emd+VUX+JmhqP8DiSebwUjkX/xD
         E8NU5NrS63240TTvZRj8xjiTkNC1kWbIrlbgr9GYK7qACdpGWdsp/pjcpXxgFQ+O0icc
         JyjihzIUkeuBURRbZHCo8YhWBgw43FTpDONN9LLP6OjrcOnKNelftx6DDhTXemZH6G5q
         ancA==
X-Forwarded-Encrypted: i=1; AL+hErH6WcxHF2AQlCciEgMaQ6oRwiInO2N/dxFx2wxGKxN0rn1yfSW+t1c/jtK9k3F26CyXV+KnOkGvPEo1@vger.kernel.org
X-Gm-Message-State: APuU4Z/5X5ttFSHTPv2gseLRKyZIbcLoemo6bOeY3f5fh4lnlIcb0gIl
	6Fp0fIAy+YStxIjRmZh2eTYS/G3/qtxIcd+cuGYQX0gQM+Gp1JYZ5Z4z/e6jSmz4ccoCkHuohhd
	3WMnN9Up+qjBujNDDtWbH4gHbUhRnSpBC/thd4Zc1ohKOtl+GorSe8BsQawe4EiY=
X-Gm-Gg: AZFdTZdXbRwlNKTsY4MoQzprmGnDmZOw255QwdQR3SuLTYa0fCKpdnDczDnt2HHK60C
	fPPoQdYz1HjgqSR/c5S21ekeS2ce/TsFRoOLEXsdAepOi7THIWUy6yHWLx+pM9QP7AUkfvcpWhp
	R2WS1/+HzaRlEIEfSdOrC3bStS6xD16jBY6LQYK4BWKfGGdaN6b/Aw7d0z4Rfq+ZyXtD31OptxK
	etz1QuecIGHSI0g3TAy8i2nZC92mYL54ZJokoq0AxVNEKYUs6TR0dlldxILtdbEzEdx9x47ZJkr
	7ZTXAH0OyKhQptt5fiSSKuIncMlkdGyey+b/bCZJkq9qoTy8vb93e7S0H0MY0HpZOe9cG/O/E02
	/zdzR3xFxNCjgQNLGrGf0K9sX/BPiYjarqxWsphaP/JD+i7o2mu9l58ivErLyo28AX7K6f30Et9
	3i338VNPBqkKL10qu2BDK/VMRGfPjhwK8i66lSUI5GJgcj8/t/cbrqhtztRJdlsonN1eUpXe3sP
	fva3jzx2Wj6n512bTFqH/NkXojytc5XXN4wz5nV4FIsA1tL7yuF
X-Received: by 2002:a17:907:7b86:b0:c50:5005:8ecf with SMTP id a640c23a62f3a-c55f3a7b647mr686774066b.8.1797341221983;
        Tue, 15 Dec 2026 05:27:01 -0800 (PST)
X-Received: by 2002:a17:907:7b86:b0:c50:5005:8ecf with SMTP id a640c23a62f3a-c55f3a7b647mr686770366b.8.1797341221485;
        Tue, 15 Dec 2026 05:27:01 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm59666466b.49.2026.12.15.05.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:27:01 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Alejandro Pacheco <ale@alepacheco.dev>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] libceph: validate CRUSH tree buckets and renew rejected initial OSDMap
Date: Tue, 15 Dec 2026 13:27:00 +0000
Message-Id: <20261215132700.3652316-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev>
References: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev>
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

Hi Alejandro,

Keeping the subscription at epoch 0 on -ENOMEM addresses my concern
with v3. A monitor reconnect can now retry the same full map without
waiting for the cluster to publish a new epoch.

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
