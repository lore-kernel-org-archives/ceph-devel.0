Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810996;
	b=2fSAWhmgQH63SXVzRkRRCUChOXr2kpS/gtJunoztR5eUidodGcM0bC1pnhC/EGQylANJ
	 /SMESi8j4gbQjdkLB6WhJbRuufy+ESRIXlVJXkyvsTIkamFfK0j/onPGDTs0r6vphEWCG
	 /LoFAi2FehrTnUs9w7FjHdqVrSe+fODlBWz5Tk1uaphIPDpIjCF6Gp0BMc8i30HiDDQro
	 oQB/qIvZjU42Ee93vLQGS7MPvqP+wfowTvGyhWH6iPbB9AhddV/h4UNz3r+dH7iRDPazY
	 uR3yQ5D9ajo4GcJb+xovCW/ZXrnjqTt6xf5K9GNBwr7dLgrE00+7bZ0o8yXyrEQUFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810996;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
	b=EXU5/A2X3b3DXJ5mYzTBOAiiIiT2RhA7SAWEdZzL7lMVJ/x7fMJnRDWYdevKgDGsTfDd
	 OZ9RB8O6C9PwKtn9X2CyRX4LSXuI2yfDt1SX3feuusAk5Cn1KYjJUwAhEpNY13VBN8uJi
	 MfRoAfx7N21hG9IpuBwYAa+d592+2gjSv5Vm83dCpSL9iiXeFyj2TgGi0xrOYMtfg9GTI
	 mukoJ8aNKiMy1880CCgZSE8FxkdgQ6iQzyYOmDLRXCEpNUeDd2/id2wAcgffPI0Zgkt0U
	 Gjjm72a35tXwWHngOE3lE0s6taQE5xcbJmFZrCX7tmbOU/TRoHX9VfBzdEOTCho1f4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A8Eu7xwg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QuSdORCm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38A8606A32F
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A8Eu7xwg;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QuSdORCm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796810995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
	b=A8Eu7xwgy6+Kx8ILVmlu9OQo31F7UVk8eAwDI6AhQvWVZnPfrjGmYYXxZoUZqmXOSLYC1D
	akz87VqNDf08yIpv81+d7c81Q5Fr41EeP31LDcsdN7QQu3nfdvhOgBuhXtjeKrgYmfIb2h
	GnDyrlhd6Hh9/TljpZsr/+lS9AfgZjE=
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com
 [209.85.208.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-693--OtVQbQuM3ObM7XnJe2r5A-1; Wed, 9 Dec 2026 10:09:53 +0000
X-MC-Unique: -OtVQbQuM3ObM7XnJe2r5A-1
X-Mimecast-MFC-AGG-ID: -OtVQbQuM3ObM7XnJe2r5A_1796810992
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6ba63cc6d3aso687175a12.2
        for <ceph-devel@vger.kernel.org>; Wed, 09 Dec 2026 02:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796810992; x=1797415792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
        b=QuSdORCm3x7Nu2Xks49/ZVsQPdGThEBVguXJvosFuKfOMVRn6KZ+EkYPzjFPxkp5k6
         dQrRwCEo61DV0K6odEGD5KfPTAxgOs2enrmD+ANWMAAyueUfrpYJxGrkGRgoWe5lRvRK
         hlc3ljP4lQutonCc6llh/B6rcFcnI+Llhp88x44/5rAGm6+g6/gVaXvu4ZmeO5jb6j4w
         aQP+cYEr9WN1wBJR64H27K/QnMwjPkxlM7VXIz+WzdIC0ozomSG7azY1HoRluKvxCXgY
         EGdDtUXrz3shwkFA8pQrhA3DWSHS4NtVlApjzrK9AfY7dHG2d5pD7m0Lwvhtp1ctMDGs
         0SUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810992; x=1797415792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
        b=C0cBmx81U57fO3CeNPyk+AcxVcrsP/KE5jYsKLaveGtlEJmtPK9xysHLq9kl7H5aOD
         JeZfFN4+uS0DrAsO5ELo80HH/0gCZ/LSm7JwmnQt45TDlKH5lRTZcGi5Ofwnfud8qyAQ
         fqIYttZSPD8jHVYPaxPimk7qGbJmIqWac+K7bc06ezlMQixWVZ4MziMDT4LzFHCUWz71
         +G6D1hYJtcUJVrXcU+5WJZLd94mUzbRxAoV4MjyBBWU8P9w20mNkt/4EvUu/++mdwjNO
         W9ILgwg73aEKUGkwWKunUbNm1QZbgtkRLrVHTgtg97nWz3NbNb1O90WedwCa0KQ1odnZ
         joGw==
X-Forwarded-Encrypted: i=1; AL+hErEXS9Juu68+OUkAbWzW4zFz7vgs6G4wBI/wyZhESD6sVC5fH3MF2PODkMgiKNX/u0mU1YUwqBssbg5d@vger.kernel.org
X-Gm-Message-State: AB4q+uEsmNML4orJhRPrAXXx5rUfoNGVozbiLlHdgR0dUZ4LXzkmZPb8
	xWSdwQ0KvKRtTCqdR0/vN5LXRHxXx4ZCOVqZGKmDEEGE0mUGM3hhxHVVBzv4bgh+h0UkqjXU+th
	k5p5A1akQ34RicMoG62WpAnVe6px+seACd7BvPYg/yey7UQkMm/M+OZLBQokn3P4=
X-Gm-Gg: AZFdTZcuyydudZ1WeSBY4g/+quJKiKInsLcJGhEKlhb5Wc5mVg0XZm3fDJvUSfI++8F
	1BBXWKAWuNKNuITLj1QENpZIa5XqATbYSOvolQONCyniFu7sEjeVD+8KfH5IC7zydHpcA+ZdhtT
	N8ajCAy1S05hvdnFs5pE3HhxSxHpTb9EmEveo6LMK5axjrhyz/GqFyL+oWAmYAtZgRNVlADmtEk
	sqHD5mOZg7A+5Z2MaF3hk4WQfw9cUmXEJwpeFFZ0MR0IjnKdMVpQEhX7oO4gq33PIHVq1/kwaGH
	Qzy9cWFOrbWsrSciJr1w1b5nmbQs29iDURz4t4idTatxGImFL55c3ukNg/2iDtV9kogaMpVhPPI
	TZscLZZaUD+6kVjVWGJA4ZROJ1xxgpgV02HYS1HfoBr4wNE5rvdIkk8yVx4ttomPARNI4lt4am/
	I2X/gedB6iZKCGg9C00zbzT5hijWgpoukBozbd/gHuvXkTKmlspDC59mGh3xJAMgLThmWu9Htb4
	9rwKpOgLZ048BBNPifJHhRFc4SDA+GaID+m0Ygi4RwJcuh/m85h
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1264748a12.43.1796810991882;
        Wed, 09 Dec 2026 02:09:51 -0800 (PST)
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1264740a12.43.1796810991559;
        Wed, 09 Dec 2026 02:09:51 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660dc2sm574628a12.27.2026.12.09.02.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:09:50 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	=?UTF-8?Q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] libceph: fix OSD request re-targeting on PG merges
Date: Wed,  9 Dec 2026 10:09:48 +0000
Message-Id: <20261209100948.2591457-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
References: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

Checking the target tier's resend epoch addresses the pending-merge
case I raised on v1. For both patches:

Acked-by: Alex Markuze <amarkuze@redhat.com>
