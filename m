Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608566;
	b=5mexpha9YlUOXAlqZFFJSoxS0kKcEENiTbSnrus+GCN6skq+TrRbLc2b1gP8ocO9DvnM
	 XPz/5SFAqI7DyGE+1dTdDCjLgE4SCjn2GCEnU/SOF17ou1qYZVfhbAd1g/DyG7A7Q/YZc
	 5NdEowWrQa5nTs87L2w4hnAiEZpUZdUU3dOsc+6fwMLL00vv8DelEkYjZdoLjVypVtg1w
	 Oo1XpkmzvFG85L5Co5EqknwesRCHp314/Oa4eBcwOW/ewGJO14JXCF/qQDRZ17AY6PIcQ
	 sGvoRz9gzlq7nzrJwTunst78HQaD8vmaaY8ycKCZWV941wlfMPk4pMLe1feEtkM3hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
	b=XLKr2A7S+Oue8IoaiHOhvQ+CwMLdv2WcvX7VhCiHevTgBoOcLwaM5MN1mlsFkjTIe3Zf
	 It6nqunkXnavHvlj+bi+ooQ0rFlnW9zwa8ydI3u1JBYv01jikM1P/a+Y/X3+pQZMQNHDb
	 y206lyXHKnWHt80I5/Dfce6VKEXuzU/VGe/NqufsEq/t2U87ldJ4g0ku3E1dfw2+cvPNX
	 7+rtJ11nVCDr7vMKkQRq8hBYvm3FT8nFl/CxVfBEbsXqHNcMaZk5ny8HL8bQhmZGh+F0q
	 zDj28TyFnGoL4GNi8CRS+FgyL5oUuiBXzb6FcvpPbJj2gtmEOGwH0ej1CHPF+BDqfmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yWaCmwnZ;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE83606A32E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 15:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE83606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yWaCmwnZ
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4d113bb814eso679995fac.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 07:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608565; x=1798213365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=yWaCmwnZ9uSDrgaUPP1WFHArK2brXCOWzb/DxNnB6EbAkTORpbikq3wP5kb4dcEe5i
         syCE+MoRcZk6H6czxraSHKw8ydqUyQY4Y7dr209IsyUcOWNaL5sOwYc9MRMEqBQdUZOS
         OYgovLUU7x9FSWNVDzA72uqrKpyMvku9icBMV0LrUgrwPpC0cVtvfRm36P8/vuGg/ebY
         b5TkFVDcBcw+TY37Xirr/y8aPYjrEVoV7Eoc8yd/pT1zjTJ7eUfE1SBh9bc/JLF9kcB9
         3Rk6S68YmqeYaQ/xyxLzQVnTjMMXQtgs92jEzWldq3qWpol8n/dWilUuYFFaZHzZsL0P
         oT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608565; x=1798213365;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=BLaMvd4AW9E0brlPsgs+m1OBeuF0b/r6aaaTcQ0XQngb3bFis9I+Rh6j/FjYuvdOzY
         DBqRBpjC3mIalaq84PNZsz5o95ufr8NQdjkMrSYqXt9X3hfxpm32CnOo7jRtispuA5tP
         PigDBDBnVjZfYXnXBj29luZmQOk7DlMskA13S9UvsQCKLG/HGgnNdvlHv+iBnPb3pNAx
         rTE9gqpMYmhe83rKNxM4tyDkeKyPWBCA4JUtozHB97iRTY9WBiN7ufMpJ5J+udsyAoNZ
         g5VX+02F2I/h7jPnspB7vzMTmCsD9jFrTQIqh0VBV6f99oOrDJJdWYQcQ8vR2dJEmGW9
         S+9A==
X-Forwarded-Encrypted: i=1; AL+hErFBpW4XBgsmvK9ICtL6rFlQOTphHhEhGg/keTgPtzRk8yIDtn19CJRvmHuY2uiOVeXkpdstz3MbDIxH@vger.kernel.org
X-Gm-Message-State: AB4q+uFo6l1Z1gOtFDolIt0gbyYk2qO93/WzFuJt5+RDBBtIWasrFw94
	WN1fd71XIDkr16t3PjXvIH7naotZnGl5eE5JAkNyjk90MpMPoZHpknZtLUUiy2RLr0o=
X-Gm-Gg: AZFdTZcoxk6sA2vB4KRnG1TL0OUbxiDnO8Mn1L28pk4wowlBldiqpAtqD1VWbCG892w
	wfKSm6kltMRWXyfvL+F+99LrvVJai6lpAPvQTUWCYs3zbX2U3Z3rh+4fvWKJ5SbHuT4yY8/TqEU
	IXfL7ry504WnxUt5f9FJbH41OXRKvxAJdXNdQ+DnSv/n6mAQYutY2ATbpL7NUXwlAfwQ+jThgem
	faKJxuaWJ30WPShrXAhKx3Z0fpe1SKHpBgrgTySZoPPSMw0qHwpGHKZ7KwRNo7IRrzUYDmGY3zf
	axaIKtGmVsRvB5S1ATkpDQ380XTJw6R7m0CdK6M3fBdlxwD9VhKSJggc8hakUZ1x/WdjhtO5pz6
	huqxevUtadXAMYq10O1H43eoxRHKoijAYXZ1ATlmOLvOVI/nI2SHCXMEyQxY6xvDgCaWAMTmMER
	JWchDNZAaXo01mDu5HGOdv7hwrMt6/6Pw3c1GDSrqxyvK+QXKVPOldtPzvJqVKjJBQrtbkEXMCA
	fy/NkNjxpvHSC7Y3Ul9IAT3XCOnVtjdsIuEJfVqwSNmnyychb8+ldzm2vzo1gfvjY8K5hseFq0a
	hdI/yl2n8/fRxYv7wjWXtJvZCYapB6zCjfjxexrC7MCkNecVGKySFhOIucFTPVYnu5OEB0ZTMXY
	kTWQsC+O/RPgdfYYCGsmHIK3iyxsoO3sclAPKj7FQdlDFIa23KywD06ctPBz7wQjLWqSh
X-Received: by 2002:a05:6871:7516:b0:4a8:15a:b062 with SMTP id 586e51a60fabf-51112181cd9mr177787fac.25.1797608564708;
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50caec809cfsm4572035fac.2.2026.12.18.07.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Nass?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
 Ng Tian Xun <luckilystar08@gmail.com>, 
 =?utf-8?q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
 Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261218150519.74965-1-frederic.nass@clyso.com>
References: <20261218150519.74965-1-frederic.nass@clyso.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
Message-Id: <179760856315.23777.7479217075289481430.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:42:43 -0700
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 18 Dec 2026 16:05:19 +0100, Frédéric Nass wrote:
> Since commit c0e473a0d226 ("block: fix race between set_blocksize and
> read paths"), buffered reads and writes on a block device hold the bdev
> inode's i_rwsem in shared mode across the whole I/O, while
> blkdev_llseek() takes it in exclusive mode.  lseek() on a block device
> therefore has to wait for the buffered reads in flight on that device
> to complete, and readers arriving behind a waiting lseek() have to wait
> in turn.  Processes doing lseek() + read() on the same block device end
> up running one at a time.
> 
> [...]

Applied, thanks!

[1/1] block: don't take i_rwsem in blkdev_llseek()
      commit: 755f95521055dd79e3092b5c72ca5729d99ea791

Best regards,
-- 
Jens Axboe



