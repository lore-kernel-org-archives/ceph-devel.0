Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617012;
	b=kik7N6dkahegiKOLmDgkYLwme1qJWjo44G7hlcbZKK2ci8vVfqC8aCIb4wUaXr2+Tp10
	 GUgldXjy0XG+2n2GQbZA3aTcCoXK/fweFpIzUbJW57eqQJQOJn4qiz17KJe4ey4CKHE1P
	 aTcSM/ULHqdW745yJKsTk4C9VuAacZeDI/vPD3A04c0YqtT5hDVEi/zgFrWUgxcuSfLNK
	 LlNOsIlliPtE8I+TkTOl/UQDuCt7sqtWkoD46v7EemirGaliqDXs8QZVd2nbB8VdVjTyo
	 ioXX+1rGwJnuJ4vyps75+vUynFf8bcjS3ikNXgw4f4913mYWyTFsFGECryiBAePX+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617012;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
	b=jBewPfoBuMtoPTx09Oz+0r8iwTcFgalRVGLddz1ilSUVnokW+wO+n2G9B5V6fV5hDHdh
	 VDJmkq+EunT0up2f9RJco9dlRVmx+pC2D+uH5oUVaZnYzfFLuF38nuA4MclTTeZ8d/pfA
	 GYvOweJiSaOqayz+aK54n4qetHbIK1ODILO8Mg1sgX0Z0BgnZ5y92P6fRXQ5cCbkZ7FQy
	 SAeNjr38xyzDC+IWU41KIUUGOFgadH0B7bfClXVjx8RY2ClF8/UBvkvcj0v84P6s95bP9
	 y7nn22BmhXWRLWkW7TIZelKNO/xR892wQ0gAgyx21AE4UQpiK2wWA77M3qLpwCYUobA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="OTSSzL/M";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B3MB11Ob;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04C2606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 18:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OTSSzL/M;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B3MB11Ob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797617010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
	b=OTSSzL/MAK/L4X8mjqssxqh3F9mbVByFoW6nu2oj1s+0wp7hmVEj8wDgaCKdSMXgVcJZMB
	ysUI4we0Pxo4wpbQWKPs9Jz4A8sFfSZmM5xNmM4+eTgau7EUYew/93GWSKlQAqYlBc7SXC
	/Q3Mqy62ajF22kE3bLjRiZba/Endlvs=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-350-SL_msxlgO6ibrwswlyoLdw-1; Fri, 18 Dec 2026 18:03:29 +0000
X-MC-Unique: SL_msxlgO6ibrwswlyoLdw-1
X-Mimecast-MFC-AGG-ID: SL_msxlgO6ibrwswlyoLdw_1797617008
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c4d288b67ccso196250566b.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 10:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797617008; x=1798221808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
        b=B3MB11ObvqQSBfP1iRKPdC7myTGnaXRTx1Pb5II+L9rFYfn+2VAG7mj32q2K0yScdV
         MQ6mg1laNRC2BtntU5j1oH0KaWlLaMF0M9VzLHxS2EyM5h8sUwmYvGmoOnMofG2fU2af
         56BddQJw3uFq9dsnIvDwAIMXyOzIdx/6NYwijrkd4UcwSOtLu9xXBNesbU2XLAv15zSO
         uXJKuFDDjAVaTS3xB5JO9zb8+w5dC/Hv9yODT6XCIFpbGDK7pa8qPOEy19jL2zbdAHaa
         LBVa4pwHykBTmoLt3Pm9nPrvmokLKKRrirfJLwWdJ6i/Ao+Ni1pNq/EC4cq0/sSD1Zxz
         A2Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617008; x=1798221808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WiCSlt9EO/HrsfxwAtV6gMTu3OGO9FuQzO0CT9rqtlU=;
        b=nsaVxD2IjBQvjy07DjEWkFc0HCuW4azXVbZ3cLXgr5Qi4kZpf+dap2nA4cg1VTCIWL
         Y5LAAa9qBuMgS5oeNWsyHmsuNTHjB5k2wA/jRAw8nlpz8yiQUlwW00JOGdz1WrjScWxj
         1tCjG/q68SxYD6S9fiKtIdCUopRJ9PX2veWgK1Xiwaxr8T1vQElAcIsNjBI7T6HAxlo3
         ru5GkqIQsKKouukQdnE1LJS3wdrXCZ5NGiJFa1vA749Yq+FJQP3Kgu/njJqevxjTEvbs
         v56EKVx5/JNx3V+Fk87DpA9Bw+I0RnBR7vlfmkDgAKeuLHmyxL2Hyei8MN/kx6hMaKlh
         Kasw==
X-Forwarded-Encrypted: i=1; AL+hErHQh4vFGeH55vMcDo78QmH31qjgOVK1Nhp0gr1iUesxvNtrhQr5fw89ibaxwpSeHmPYUxNMMuW+zmgF@vger.kernel.org
X-Gm-Message-State: AB4q+uECK7DMw9Mz8arPJZa3IMWM/LKW6j+tcLkIRokDYhmlwPqWCTNg
	C7b8nqrwcDqo917QessZ9zGhn4yE9w3aUdAskT9+uPgM0qR+cJyg5/bhJxdTrOXySrEihUcLuEg
	llTqJymgm6QH67xq+nQKqEpMIVIyTFrUM92UlmTuUeZcg22VpcacSVH+LjZ/CxvI=
X-Gm-Gg: AZFdTZfkw+SNfQrgk2vhLbt2sEg9c8uZaUelZMg0VBHEKoUq9CNMaRFBOIIO18mOvu6
	5xPyqX9Q1fVSw9aVUsMfKkvLzvlZMvsvmFF3jNa8H7yBrkFY2EqfRcpYyAiEWIfCb/GPKotwLJb
	cnritAwCBONDR68FaGHyIr8zzEFOcLWhZ/JknxkmbZoBK+NDqzpmerkCzBt7O2AldfsEmlo8bo2
	hwnvzhz1h1xAHO2LesV/HWfMh54NBD0g1jCaj6ghZIXp6rczFgHou8PEyhmhS6lgBOy6EAhbkK0
	8W6SgKYpPlutJd5v0Zn9abNR80S2wrQsQRkVGGK600GE0fg6tv1+msn00zApFxCK4Ga55qqm2Ny
	5w7Mj9WoHNNzvE3uJwUPrQIht4LH0Q3hgu5bJOXrLf+HLvj8qUcPOYBz9VyV75EGbeXAXOfJOIj
	r7mFHOf6wmmD3GhxhJqdS1BTBD1uR9UYBqdLnfeHd9z6ZcS6niPosmlqTk710DosPA6zKMyC6Su
	wWsX4N5xQScfVQ/CFQ+DuCE6hG1qaVI0PKsI+1WztGP5jCGFLBVh8NkglCaIyM=
X-Received: by 2002:a17:907:3e0e:b0:c46:d493:501a with SMTP id a640c23a62f3a-c56a35bce7emr486121666b.22.1797617008224;
        Fri, 18 Dec 2026 10:03:28 -0800 (PST)
X-Received: by 2002:a17:907:3e0e:b0:c46:d493:501a with SMTP id a640c23a62f3a-c56a35bce7emr486118166b.22.1797617007841;
        Fri, 18 Dec 2026 10:03:27 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm286901466b.73.2026.12.18.10.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:26 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] ceph: only check the caps of a clean file early after its last close
Date: Fri, 18 Dec 2026 18:03:25 +0000
Message-Id: <20261218180325.4049767-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-cap-idle-release-clean-only-v3-1-32ede4efa051@clyso.com>
References: <20261216-ceph-cap-idle-release-clean-only-v3-1-32ede4efa051@clyso.com>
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

Thanks, Xiubo. Checking for issued BUFFER keeps the early cap check
in the LOCK_MIX case.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
