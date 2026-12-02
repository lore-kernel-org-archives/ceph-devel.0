Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212829;
	b=Zd/LdFfGmkgr8d5zj3wAOlldj9RPQaO6MYwsMI7qUvz29sUtR/oZuyHOsOyoQ5zmCnH6
	 9T0SAAYSKaAGDKf5VWGNTvfWSS0wuw/F3d3VLJ5YjussSiw2OF16pTKcPGU1mOPJvDXGU
	 fDW4qXY/N1rLAiqkS680OO0uiBV/KexTHrqU9NIT/AqLEeRT4AlLz7OLNPpxfK0qyIWlv
	 sOCKVYX7JqyK7bplpLy35PF+HWrlvZzfB3TvgBs8IVFjJXt6e2dzJBm2yvwVevfgKCnfT
	 ReTbIe9F2Sym5VGmqUBWq8CputFlQW95WZBqC5GVhkUBf71SRO9rqvjVAselqjhrhrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212829;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
	b=18a80L7SQ94UV/RgkEbBOoduojA0OAKsf2WTGOKJ6CRIm55+xRbS/8o+kmJRVQ4fStWs
	 apbRzNeVFatSGLzqe2bNdmo0wl53BT2LQWka7VnTPGWw+30laVEGcIYzAC8iqa45mu2y/
	 XZstB+lU1B7YC7ysW6NVNuV2Y9E0HEYuD4FGHYXW2oXgtNPv+jgPMRbu1ijDL3ElRrMA8
	 EOU2uN9Z6oYbrSmtnDvJJ1IaOin93sQWbEB/0S+qhFk8QtNFbNSDLh8asuNURvEaG5XE+
	 TMrxC5aiHOOJF0DHU0aNDpAqaXo65Qo2Aki+2GiJUuEaGKuu/QuQvKXsCjRSgC8fZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ByogIwHl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g7eaqYqs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EAF606A31A
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 12:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ByogIwHl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g7eaqYqs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796212829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
	b=ByogIwHl4kU+ja+FzTqkopxTk0RSln5Cns6r6gy8v3vBZ/Zp9qej4FYjviR86Og2/PKBVG
	aDQWuEYSo2TrAwfKBBcXhtZ80bVWlMAfgLRbIRuubodtuvoNT678sN7YBBIIxO2ZV+Qeug
	wUU0Xvlsf/5AAAmPA1WPu9a2FkaAVyQ=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-110--9J0rdDeOUyJzVByh3eMKA-1; Wed, 2 Dec 2026 12:00:26 +0000
X-MC-Unique: -9J0rdDeOUyJzVByh3eMKA-1
X-Mimecast-MFC-AGG-ID: -9J0rdDeOUyJzVByh3eMKA_1796212825
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5207d70396so270106266b.2
        for <ceph-devel@vger.kernel.org>; Wed, 02 Dec 2026 04:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796212825; x=1796817625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
        b=g7eaqYqsUlITih0qnvdRUOh1WnZh3BeatVKkPwfQZp+CN+RVGLSBQk5B4JFs7jMofq
         OlMvsYlOcPJR+4AHHD5eClhxqDV7aZsmYq13rrGqzAmHGWDhXALGcPcVQKTiHANyYTKn
         qhQ3OVT4CJZBHvyB0X5CTB2jS3RJHIcJcuy/Cm2LDpWzRm9yClTKyQbDzk/JLTVweOF1
         ez0C0TmkpF9xPjhk9Hc1Wi05KTS5n1cTxIRePL555BFjVCaSscFbv57kCdlSxPNk4yCn
         gF0Gfp2NUloLMRxmX0X2sl3hOSj0Lw/yav8ZYe7vTaQor6llIkgS4VJpjRHrjyQmoheq
         tdsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212825; x=1796817625;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwtRND+r1OIIK55ZcGJJM1uW5NJHpGt1kkcW4kyYRRQ=;
        b=LRrnRexsFnJpJi2kFvs/XxpB6xXNFjg6TVFWTYCibhHT9vlJ8cxshy/BYVZufuPgf1
         pYe0as1xYSjLNNaUMGKH/cwAR3/moDKlG0Y6TShjROryPX8Hb23uA3///eqP9sgV5l+p
         HBD15/ojVLqHeAaKidBPI4J8Mv/jxMCAl9z5+igkNwV7NTRlGNwqalKj1uRzj141s5de
         zAgpBTXd1rVY7FDWyh0ZTWB2AiTHAC2eF/r5/KnizoBxZnATeQcG0+AYkLn+InF1T7in
         eHf4+G5oiynpYAWXIokABoiEkfjJKERmWmauzd2qArydjKUXKt4W/gK7+MZ8ATfX4MOv
         wClQ==
X-Forwarded-Encrypted: i=1; AL+hErE7RXlfWKyLoRWErglzFU2Fx4q2kRgm8DxDuemq+LOu+gjv7maFJVmO5loZpELhUY06Ty74IWqNn2Go@vger.kernel.org
X-Gm-Message-State: APuU4Z/tRDMbJHGqdfJd04Vmz0zsybF2GDH5mMI+GcSVYxAXS9GvM1f3
	9N6jr3f6ZcDSUS2wP6L8UfCSng3nPDSZiWcS4rwdM+BYqL3jZmYxflrCIzpcMf3fJwJU2akLaU2
	rOjOpja430HAErGitg3G/uMXY2rp+EhHhPZwKVb9Q0pt5dDg/UQQz5EwXqjeZAnA=
X-Gm-Gg: AZFdTZcrchxUN31c9peC8lu/qHbUYwX9Lz6O/wRJZBqytNw9pqUfMNZZDMhRIik8dAf
	S0egIrkOByv8j1LkHoOiR1OUxw4ST5d07O8UHO5hmk1ldYvqrD53BnHlZYeTP28fON5nC16nlbs
	4kWLij6Y14PycN8pXDK9NR29kg1D8rl8VuOCKJgY8z2IXyWHtoOX6P1jb91eU4miuhBfHuLpdag
	PmbL1csaU0ghUZzOW1621ydgFwmc85jtEIMfaPRv4c9FJzAD2tGWR7m2vkRr5DuUGXRJBT3SPcA
	94NxmsyX8DiMmwhU5wujzw+UPU5Z/UiiBLcmWIvuyA6Oc/JUi03UraS8MMU8GGtlLd9YzMnWnHr
	cZd2scMw5PiSlixyuTA4aYgbG/evIHxI/WxePs54QgMbgfBLc+OSRPEWP2u9MkYQjuDQ0dHenib
	/usV6DgY8hbALZhfLceHbJfOJzjs0IDuQYtglNIAGffllgjClcoctC3HTWYLX6hPkM74X8HNNje
	U+Zyy30ZyvjE927YtvsDPvP+yRtGSmnSVg4SNlOrRwZIVo3B3HT
X-Received: by 2002:a17:907:3ccb:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c513a811d6amr3216040366b.18.1796212824947;
        Wed, 02 Dec 2026 04:00:24 -0800 (PST)
X-Received: by 2002:a17:907:3ccb:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c513a811d6amr3216037366b.18.1796212824524;
        Wed, 02 Dec 2026 04:00:24 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae679e3sm1351766266b.22.2026.12.02.04.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:00:23 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: only check the caps of a clean file early after its last close
Date: Wed,  2 Dec 2026 12:00:22 +0000
Message-Id: <20261202120022.538690-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com>
References: <20261201-ceph-cap-idle-release-clean-only-v1-1-f4bb68a744db@clyso.com>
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

If data writeback finishes shortly after the last close, the completion
check can run while the recently used write caps are still wanted. The
new guard has already skipped the idle check. A second client opening
before the wanted interval expires can leave the MDS in MIX beyond the
time the old idle check would have run.

In MIX, a non-lazy MAP_SHARED fault can dirty a folio with Fw but without
Fb. A third client can then complete a write to a different part of the
same folio, and the mapped client's later whole-folio writeback can
overwrite that write. This is possible without this patch too; skipping
the idle check can extend the window.

The CephFS POSIX documentation describes a cache-coherency limitation
when a file is mapped on multiple hosts. Does that limitation also cover
this case, with one mapped host and a separate ordinary writer whose
completed, disjoint write can later be overwritten?

Thanks,
Alex
