Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616790;
	b=dstQ8nieGmcl6RMzmMdasMlR91o24dfuklxlA7Q5rsB9cU6VnMbGB1d6qB14LsIRqGDH
	 KuHjVZpY8wdAkR9q1v0FU8WsFpLTPMFFyT/jtZsZuhIe5nvrmu56M8c42miXlijXtUAf7
	 penjMXO72iHtFDoIptTsCoRMLMrn/oBBTfF1lDfnqdzVSMoJpadY0clNVbUmiRDAhsRgp
	 qtwV+YNES0ybhHZManaZSWp8UmAK60y+0abarclDYwjlQvN0P9L49xW3RqDQMJllAHt71
	 1G5IdGS3oFhFkWT60BYmQ+Qyfw9v+DzjhfazlGSikhqFn8K0dTx3TQoG+zcxQqmn5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616790;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
	b=e6QCvmBKxYLdk3pnlZ9nXflO6kvdBr3JQ/OjMS6q+seVi5HTvPH6JZnnacRVifTYi/vJ
	 dumD5OyjgBgElKHsJeTLSRrEdt2EPpey6JIOYfYg5jClyo4m5BmhV7u7uK5WtBSM82pS2
	 e3IGAGo3clFFDi3UDzqMzwtp7VCFDhbyArV0PUzeLJ+Q8foe0dpP2W6BupmVHyQRCX04Y
	 M+oebDT+dAn3ecuDzEFOshf0sZQ+fHfrWFnPh3pSRghgJr/1cmUt71bfBnooD/lPTBzjz
	 cc7TzPCOAllV4PYsoZAdb9LRYO04ELHfonww+vuOyaOfcqdRAXKRhFBGYRkYUQEXRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AUF7W3x8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZInWkkxq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0817A606A32D
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 17:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0817A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AUF7W3x8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZInWkkxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616789;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
	b=AUF7W3x8YWm6BXty1h2CLQXzrMlrX69UvdXJriMOBxhSlOgYNrtpZ0n7NHJo0EBdlXrKgn
	lhQq/JKACXgnAurHKRZb0BoXyOdBO8iLuVFJd53ooyINZMA1TVcnfi2/ik2Srki7v0u/6k
	gyajPu+QOV5p/iEaRnfIVL5qDyRV2xQ=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-48-AagAL3srMRytAJRUPGHAQw-1; Fri, 18 Dec 2026 17:59:47 +0000
X-MC-Unique: AagAL3srMRytAJRUPGHAQw-1
X-Mimecast-MFC-AGG-ID: AagAL3srMRytAJRUPGHAQw_1797616786
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6c368d49a1bso2293099a12.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 09:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616786; x=1798221586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
        b=ZInWkkxq2I+6iwv0B/LRU3z2mQRRGmYWb3U+UbMVsD3o9/DBClcjwyvmd0WBhVE7cx
         r+0HVON17MyZzT29gzSJ4JLQNPG6H+LAzH3UToGXqRm1ML+ZeDIzEqUdJPlm7YajAE/K
         ugWJ3vfDzSBfSPXjXs2yrfT1rbE1Lz1W42OEB22wkX+iM8LNBPXbI6EpVGbrN7MVWAxo
         6pEBh5LovvQCHmeaa7uQxJJrP0/MgsM4AfGsu+kE2w+UkzE9D31jYPXKkXJFqFIrbv91
         /QtJSdr71ph9rsSnIdvGyBwLu0eOODrU4a9j3ua5oGo3UsPQjEtKB4nONipUPr4zwpSB
         IDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616786; x=1798221586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dtJR4IQrXHDAZVzvHp9APKuPoJtKCYZyWqz3WZE8Uw=;
        b=CJNVblKwqHBfVII/Bnf8DJay60J04AH59MWEI47JgTmiYWrdXR0RdTlDOUDHnubB2T
         KtoWEpeALyx0ivjFMK0uAORwUfmTjTvLzf/ioN32egYKBFPcaRAcuWZQwX/NqJ0BNe3P
         zVRRNuLfhCx74btVZI66dc8elfrSAjDiT8ps//tvZuSyqAOFQZzVcQSSmjG7FWwuI6IB
         5PD5wbGl81A+rgzYd2JgUxtvNG4nEgKoq7OTwuaRCkHFDxFlHTDYAZ9GRFVMje9TvoZ2
         vGppM1pOUenSermRy92MlyKsdfu2e9CobHT/8HCqDGttytnu9WJkwPuW+DaQ4Ml5u+zB
         0zgg==
X-Forwarded-Encrypted: i=1; AL+hErHK/NWoCQIf4Gn0Ly/r3nAMg2wOK9MW519urTblqCYVjUMgd4syidxgjWTLoISOcfEE+Jhp1XAONhUK@vger.kernel.org
X-Gm-Message-State: AB4q+uHYY4uE7eCho+M/iOsa1WMMPf4PZvlmBRYMME0mJqx0X/7VC2Qn
	c/jCI2HGl8zDP0KiYy0A2zv38jRxmxQwEVSZYhDuSOUFnjDqW9FTOyliXZok7C5E4VUfHhMo21g
	14qhvpSVsjq/EXZXghsTtE/oo/qnTdkpis2JMXQlqEM5BSk9WPVIVpx8Xnjc2CQk=
X-Gm-Gg: AZFdTZefgrQcgvbuCO2o7GmfxXMIKVpNta9mSJwqdd0TccPfFQgVZ26urQ92AFN2MC4
	MnCGkL2oAHkMoOOFJUy8ao7TwPkbrnGazVbh7ZDLYCy269qWd3rudqYDkDDL+uo+1WVRAF6Zt2l
	nmy9ns3Ud4y6mrjOod4epmuZ0Ba8OJbpKVJo2ZLknIf26nUU0rzU0zBWuiI2KC0r5v3UEHrAnqD
	dMKqrzpbgaVnyIPuL9KARlkieKOBIlrqn+V8ErE0J1XCMfhJBrYLtfi5v6CK5/1I2bEesrG/+0K
	h+u0fOLvwQxq240E2hhhFxURy1Q08sBfpOpeQX+7Gwz1REQOoErfjN9k0gROlvnIo8aDMX2o12r
	l5tTX7DcRYmINC818YU3/TebpCO6z8X+unxC5kfwpAp12p3CorPjV6qWMTZLJRn7NAwlHvSR9EQ
	7+ioxNQWaFHb6EkbKCb3a0HR2hVGoJc3g4TKpmmi7ew55a4tilWARcjkUYOtCgKWwg+bFE2DKyZ
	2u/GXO0Sr1pftxa2zrlvCmovfZYLVamDy+VSvvVdfyAd++aMx/yOf5dRuYhCus=
X-Received: by 2002:a05:6402:c70a:10b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6cb349b7aebmr2846944a12.9.1797616785988;
        Fri, 18 Dec 2026 09:59:45 -0800 (PST)
X-Received: by 2002:a05:6402:c70a:10b0:6ba:9c67:8669 with SMTP id 4fb4d7f45d1cf-6cb349b7aebmr2846931a12.9.1797616785649;
        Fri, 18 Dec 2026 09:59:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3426805a12.1.2026.12.18.09.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:59:44 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ceph: remove a closed session's caps before unregistering it
Date: Fri, 18 Dec 2026 17:59:42 +0000
Message-Id: <20261218175942.4048160-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
References: <20261215-b4-ceph-capfix-session-close-v2-0-b87824aad2be@clyso.com>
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

Thanks, Xiubo. For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>
