Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053493;
	b=0AUbdUCPwgg6u/5zbthrSTba3CH31QPKW7nmiZl+edLqkvygL5QkUEuunQMRwbolivf6
	 +IzVtgAjpwN04mgKn2M06ffLityw912JBPAuxxUCUyXAOhaf1hSiIsKcNB29glAGjlILL
	 Zp062bI5a/jQbwJ8IrGVVHQdbAF+XyneGREMKUyV/2YnoHmcSM7PUpyVoisilfPjsWgIw
	 fdsLPy8muYZ334pz3SiONLuIKdraRd+KAOlQBA+d5JFRGgVgseFOSMZXayAYQT7Lr9Nmb
	 zcybSdJ6F2w62b8m3c32neznP4tGCy0E66ssgqQNdNjPFIincUK+RttI8LkFCVuRXzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053493;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
	b=BMiOyNIwcKEZXjas4s1odcbmnsLjCEJltUU9iytmJ5oWVpwD3xLe5nfbS/w/ZnyC45mQ
	 NfDi2rcWolu0IqNUZMAvk4/dWsqguWHJrqK9GwqbadQhTJX4rUa/0aLuwu3Mu8arNCzUg
	 jFbAoNKhGJ9tfxc1JbZ1R5GXo9TGtNcfyFUzmxgWw6aJuGXEGMHteRD125J0gMx2NkhUc
	 mocUCZnag/1SaS81gPNMEzLb445H8/U1AfmVBE0OBEfnD3m0CAtpRsU3h6FI04sqMsKdn
	 X9FzUz64vkD7EX/K/NId415T+OpBRk/8UzYI+Bq2TTtSaTXqu387nU/LN04r80x9n2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjbJihrt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="g3/34fEM";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252E6606A327
	for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 15:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 252E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjbJihrt;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g3/34fEM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796053492;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
	b=HjbJihrt7wfZht4eTTd8fba734OeX78Pr83bBDQqh3XrHu1ScRGpH+N94+x6T9xMmEqpPk
	pv6/KOeh8JaduWrKgftLu99qAmUSCfGefW3+zs12yzSKvI9rIcW7qrWIrKtxY0/cD8wCZI
	X+eY1EdaeBGQr+Dd6wBshnvL4j7nEMQ=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-461-jwFnWQYRMzi95tATrPOTZg-1; Mon, 30 Nov 2026 15:44:50 +0000
X-MC-Unique: jwFnWQYRMzi95tATrPOTZg-1
X-Mimecast-MFC-AGG-ID: jwFnWQYRMzi95tATrPOTZg_1796053489
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecc172164aso7123457e0c.1
        for <ceph-devel@vger.kernel.org>; Mon, 30 Nov 2026 07:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796053489; x=1796658289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
        b=g3/34fEMOhEoSpi+6kzvED9jh3k3ysjg9PweJbN/6Nv/uwc39uUo3AYF4MBkW6IH1S
         r2CkkR42uinP06aPtYi3VMwtP0kynyxyUPjKXm6z9HWbxq/VV3UQ5UTOUfRoF8tr88ZI
         LNeLpQGmpBIKmfkLopi00BR0fe128aZ9o06ggvaMUS6Ut4A19qr5CAdXBntVPqVN9asJ
         OsUykDMOI2xEnViEZvB+Qf0IqifhN143s2fZ8f3WLIf0FOCitT7nAhOe0Sui6KPGqCOQ
         4nH1M9WvbIEQQdHSd215pfcLZJjKjMBP2mns6kvDRh72iRbTE75rmrfSaEvhZ2gekxkZ
         13jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053489; x=1796658289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
        b=i+rCbtSTtG+v+vypmkGjVHiLCm7VUWOZ0LmjuSjbdale2K5w0vbiMrFyH/bXpvTNZe
         zqmN5p0IsVGkW9zrF6k5thpC2AGe9fd8AxBjaWMQfoOy7XcvpO46Szy206lsl9FtZhUt
         Lvhtx7Q8rUwnSlqDuV1h9MEK7F/+Ejr9Pwdz3Ys3naUxinKn5cDt+ODwD/KcOwC+XAGf
         uh9c6qLOQ1wqgiCd5HHhIQ9Q80POLJmPMvEJz2X94vDnit4ez+1PkiHv1RGgF9hAepG1
         ops1+1fc1s3IzbUKEvBKQ08QlJpgiMdixy9epTZ8I2C9OaZLGbx7nxJU7F3cbs5jLJMt
         +O/A==
X-Forwarded-Encrypted: i=1; AL+hErGWSDQof7hgE/VnCm0Yit5AWGu+bBYHgaHubSvR77firWHOqwFtYHsxurfE0Wfh854Kic23hwsc4HHr@vger.kernel.org
X-Gm-Message-State: APuU4Z8IKM2fKlQWHpH/qvpK8uS5x3MQM9n5vQo83W6IKzVrIEyQVrFn
	zNFI+mxuIMnJh3vqPMWQCB9xgZBOSKWH9jwPykK8I6mwob2hSeShEVmvnTMhNADMFRYDuIapVyG
	F/8VolOpS+XOURcpczjTLREYFjyZrxJFUMBPlVwPgbqaTuyqUTiHbYRSUU5dl1no=
X-Gm-Gg: AZFdTZc7AqzgCB2zjVDjQvlmq8bMNwEmrt251jynAYfE+G5WrtomxjADAH9brka4zgF
	OpQmKPeS/I6/KbXJysJJSSfV/NVcpzaOXlJGG2z8fAouICe8OW92uxfCluEo8NcfPOvQ8FKuM+m
	bVk/AanVmB0/sUEdmfHjIQT2TZjuG5NpO2QpOmqlkmdi3yIxpRsZHKlmzGn7YmmyuL9xRf9qz+g
	wJrjgpWqS4qnzIQWB4n1N5X6z2BVu1IFKwQUcGEzjJ2HTlYSIV5igThlhxcsVRo6lYEK210klwy
	l9nHA/SzTnVUjQiu6vb5nsEydrNGRwUige+9mnIRKLnvGHtf/uoJ0LhYrUAFpz7WiTmeDzvZ1H+
	B+sHONLa5acRGwVMj5ERVtncCAeEwW2e7R7/KSgSTVNxbUiqPC7gzbST6wSEmh5hNdFWzxkaLXu
	Ra44d2ZafM2uO9NzGTaA66psjLMmBF7eV4Kqo1oMXX85PNBp9teM4YLdY7cjj8eC8QTwVYANitC
	SpmxJqTHC3N
X-Received: by 2002:a05:6122:1354:b0:5ee:3f2e:714c with SMTP id 71dfb90a1353d-5ee8ae8eb51mr22397172e0c.4.1796053489448;
        Mon, 30 Nov 2026 07:44:49 -0800 (PST)
X-Received: by 2002:a05:6122:1354:b0:5ee:3f2e:714c with SMTP id 71dfb90a1353d-5ee8ae8eb51mr22397112e0c.4.1796053488975;
        Mon, 30 Nov 2026 07:44:48 -0800 (PST)
Received: from cluster.. ([13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm301079356d6.10.2026.11.30.07.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:44:48 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Kaho Jiang <kj2864@nyu.edu>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+408fcc361565713f@bugs.sh
Subject: Re: [PATCH v4] ceph: Use unsigned types for snapshot split counts
Date: Mon, 30 Nov 2026 15:44:41 +0000
Message-Id: <20261130154441.33052-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126032756.265377-2-kj2864@nyu.edu>
References: <20261126032756.265377-2-kj2864@nyu.edu>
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

Hi Kaho,

Please send the unsigned split counts and array bounds checks as a
standalone fix for stable. Check both the SPLIT and non-SPLIT paths
without changing the existing snapshot error handling.

Please keep the fencing changes separate. As Xiubo noted, when snap trace
decoding fails during a cap IMPORT, v4 drops the blocklist attempt but
still closes sessions from the messenger worker. The new fence worker
also runs unmount cleanup that can free snapid mappings still held by
live snapshot inodes.

Thanks,
Alex
