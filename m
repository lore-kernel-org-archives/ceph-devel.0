Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616004;
	b=ERMN3nHguBZKa0YG5cGaE4l8rwt7kVy3dfYVZ5ywIXYe8t8iTq/pIIb8dSvc6V/UB28a
	 LEMtPhlt618iCB5PnqDgUhjYRns0yuSFjT0d4j+gm1N5sGudM1ZFfgLGcYaMlzhkp8Q6+
	 obZVZVnNlTkn3K8GuTQBNBgQK+Ln6Vs1x7DbH1m61WN1fvgshznym07FArq37jDc9+z6Q
	 kKaRlzei8cdHTSAEp21DxXMoysefFLv55RX6rbazPYvm4m/m9lXBWuK0RAf9cTqzcfsv0
	 RkfCqeOwE+9qablfzHoheb2/7tnbnJdu9Uuew1ECta/BYYIugdVZ7bEC5T22Sn61g0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616004;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
	b=iDNyYlMXSpq6Z9V+AdUnpKaeLP57rQpNaaN4z89FsnG0WAoS6Tjc1OVr24Os/Ym3w13s
	 lPqOcphVYi7LreMxEHJq2SIPtyLdu/Ds610K8+ilGSlAXXMpRATs1SzQSL0N4C/s8hdNg
	 XryBRIFYPLunKv1tO0omVN7X36DO1+0Xa1bdnv3cAjtHGCGeD+o6vtWbC8Y1d565Y3WaV
	 t86ynFtC3RMCGGjVwFK+VcA2WfWBSw6vC8KaqpeUcZOjedXbNZjJpjuyL3J949A1x3vUi
	 pn5rDYEayPJv/qtfrE2zI78yN1YWgeCdTG5NwAtx5WCGeWexmnsMtpLS3lN9N9Yv4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CHM9HCGa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G67rwSQL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB257606A32E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 17:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB257606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CHM9HCGa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G67rwSQL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
	b=CHM9HCGaMOOeVaqbhZAZ+kxB9VzJ+TVJmbvAYR6wUeZ5rZuev57zv4A7U5AzwrRs1PoZ8e
	z3kJks0DmB2IdH2GcBujlc0rsRi4f75zGYztQGG/OZoyox3Mc423mSHQmTgstVm0t2ctPn
	AD0C3FvzCfTQKfqtl3U6LS/fKBU71yc=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-269-Od6huD0NNla-yMKwdCycnw-1; Fri, 18 Dec 2026 17:46:41 +0000
X-MC-Unique: Od6huD0NNla-yMKwdCycnw-1
X-Mimecast-MFC-AGG-ID: Od6huD0NNla-yMKwdCycnw_1797616000
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c56be92aaabso92467666b.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 09:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616000; x=1798220800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
        b=G67rwSQLhtSvew5Je4cfcUX8OxUtFl7AaTgCqcXBA+DybDgEBsxhwVqcX7wogOx6iD
         4F5RB2pIcxGfm6r1jG/ylTs6pyXoWDQv+yh7G0ubuFfspCDQ300WjZCXA412srIS+lUh
         rtWxLLv0W8A3tqT3D5TvUauMmIbNhstDbxCHZq/U7hWI+MNM3nVV1Iw755zFonkLVsYv
         AfTCMLj0cJ7NBH2kA9s90nmFNCp6U9F5f4unYuj3rT5Ty+rJmHn1DYS3Wrs2cAZbRRA3
         zH6BjpgJfj+XrT34C5MhCt7aKl2NvQk9Er+DcZakNywQemkesEC0DiGEaSJ2nHweZ7FE
         khhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616000; x=1798220800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldoAaPdq3F/5HZ0uFKhp0wyVoLWSAYXOwDZc47x4ZzY=;
        b=jUPmsIN74wZfRncy4f+CYB2dmi2oWydij74gZDIi2KjjxSy9/Nru7pBTheKmkIBg28
         Bsea/xXS4uNCN7UKuTvhmYu1WkgDsPkPoVNFpskhlsmRxYJDJf3r0s6+PNxDDMvJQO01
         u7p7b08VaiBNQan7ByC+LbUHtK7LDXAbV1wCpJHQePZvY8+iTBcLhzTqFy7vRLWWelGp
         mewpRaJleueUoOFlAyBOV/qOpoWrNuzAsTAAyfsVoJHRgeGwMygOw5QavD+ASS3eYYML
         EAHV9TnaNZwf60sVt7kEV6Ue1Mda0n8MlQLBe+CBuK6Wewu/Pd/FC6cVRGOYhKL349g8
         o5Tg==
X-Forwarded-Encrypted: i=1; AL+hErGd2nCCOISgxkF1+kp+iVc3jjMKA46Ij0SZr75W1wu3uCV14wJQacAaybTwh/EkkWs5a7cq2zKmfa4E@vger.kernel.org
X-Gm-Message-State: AB4q+uG3ldmCbd6aCeGZG1mTjUIiSZOaVXLkj2U999qRDgynUq1LTYg5
	EA7HOmInJrEDj90OEBbAF9ZIfb0CZQ8nZeVZm3mCW6MN7040S3BvXkpUECEe6VF1dgud3sXXtdV
	hjchupgKfjsHL48YxXJF6ky8s8sbrirVzU1PQAJtPLsKGYaijW3sgUylp9ofShlM=
X-Gm-Gg: AZFdTZdHUQCSeJ+FLcKV26b8/VJQaDymk1+QPECjcVmDsoKpxN54/mG7Bk3RnjdCplf
	qePnkarMOnjugrYc+BaElsJoQK3/IUUonUa7HjNRSFDBOrCqedrS0Og+Qw79KwP4H0r9sA6v2w8
	2XgWLJbqGxTFyoi1xu3+6vwuSdw2i0bwLcAkIYPyTubtJY+7RmCn3ATp0k5NmpKgC1o0jf7frBx
	6T/7Ccabmet8EXoJeSVDuGW3z3M+4hhHDw5uR6rw62fBQmXHZ0op+zqnCDoL5kTmMp3Sl0TV188
	6cnD5iXKMqIbCYTCOBffsoMxXaDcF1uXomH+Pukx4H1mb6DaAnh8D3BwDuzPdO4KzeH4sWm5nFw
	XwHeIbpTKcT5SO3iVNBSzoAfw2J8LxCsiBQZ4FS8Pt6WtKVwLag2Cth/BToyjhjMKEkM4PWrgGZ
	51RXCykHAdERXWGzGX3jwAKKE/FWQLRYPiNcNEesGQvxgT/yiyyDk8KFqf7FaUzL8ZYIhtb0otv
	FHwRnlVp509iMhVOnr2jYv/6VBH5rXNi1B79bg85Scp3qes+pHtrRkpMbcLDBk=
X-Received: by 2002:a17:907:3d8c:b0:c55:4409:71cc with SMTP id a640c23a62f3a-c56a37010aemr499240466b.24.1797615999817;
        Fri, 18 Dec 2026 09:46:39 -0800 (PST)
X-Received: by 2002:a17:907:3d8c:b0:c55:4409:71cc with SMTP id a640c23a62f3a-c56a37010aemr499238966b.24.1797615999428;
        Fri, 18 Dec 2026 09:46:39 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm57021566b.76.2026.12.18.09.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:46:38 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] libceph: support pg_upmap_primary (the read balancer)
Date: Fri, 18 Dec 2026 17:46:37 +0000
Message-Id: <20261218174637.4045100-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
References: <20261214-b4-libceph-upmap-primary-v4-0-a8a00522c8cd@clyso.com>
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

In 3/5, handle_backoff_unblock() can send a new request that
__submit_request() paused because the map is invalid. The unblock
walks all requests in the range, not just those held by the backoff,
and send_request() clears r_t.paused.

For example, with a PG backoff in place and the pool over quota,
let an unrelated incremental fail, then queue a krbd overwrite with
abort_on_full. If UNBLOCK arrives before the replacement map, the
write can reach the OSD and succeed instead of getting -ENOSPC.
An in-place overwrite need not increase the byte or object count,
so the OSD's pool-full check won't necessarily stop it.

Please skip paused requests in the resend loop after removing the
backoff. The full-map scan will reconsider them once the map is valid.

Thanks,
Alex
