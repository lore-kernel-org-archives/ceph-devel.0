Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935906;
	b=tp0H+xcU+lxFyb967P49meatxY8ljXX0Ihbo4JaZKVrv5sVnyL4GmxC0VfV8KA6jKI+9
	 jqsDDr6g0nnwfcQnrbDnIhpeGzIMTYvDpaE+8x/3We9nLe2OkLahJ9F9nb0mHPh82qSrf
	 tb9+uuOZpfihyRUOaKMqhqJJOw7uTjzUFQ4JOSkQbuAnUoN/jQUKvYKCuVGssShIgWOyi
	 TyhiMHL68w5ycCyuRBICIQVqewmUBZIS5d2XGbt5pfN4jzZNGFd8yHAPnjmhxYR3+0xd5
	 J8r4Y+jOspRP3BpCDqHBwNcuUU6urS6ERPXjc0L8gbo13WKBnawxYtBcEIPMH8hF35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2qT6RTSXj7qT2qSlZiESEb9H/AIQoSHOPhZ3YtR+obY=;
	b=jKnYr5VAlyLm+ZRys4l1FmyXPhiLcW9vfU3Ki4IvtT1p/SYj46zyCknR4aK+JncaONNN
	 S5D5ukyDqBZD1Gq+aGNt/Wmr+K9/wzwNHQLmZcJaYuErcajh8TkrXS0xuFNFcEhwe61LF
	 +KDaMOhXulPWiBUCGwVNK24i8QQmuQW1K1e7yWGjVKlDq1GxtIaaoYwIDxg8vU/HV8qf6
	 dIbZ6lVv+QxFYxHWUshgHf9qISyHijcFfNdJWHgO14KxIdoDdN8VYmPJvozYqsbSynrEw
	 mI1sTQBLPgGZtRu6PEdzQA1xGlmrjklDDN7Gp1L3YJtSKZoJCyJeaU/YtQLjz6yZP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=h7p8ci5I;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DCD606A33B
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 10:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DCD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=h7p8ci5I
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso5919665e9.1
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797935904; x=1798540704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2qT6RTSXj7qT2qSlZiESEb9H/AIQoSHOPhZ3YtR+obY=;
        b=h7p8ci5IMlTOxGgjOF9btsfNPDzoAhXmLcwQT/qKtDH44JOCn7fTEfkyH1zwwomIFC
         O/cSf3S7W+TtBx2fwHWv8h90dKo1T9fn+D/279sJb46bq4paprcZgmZbpP8+7qrpUIhS
         0wq4brBj2ZCkGc8r3QEuO7wi2Bmwu0Zbf+GfyIFQSRUA+oIq46ePoLgWbaXiwQ9klbLM
         cbL14eAMkwdfTxFN+hLYx1PC3lpxtUc9J2lgzycfakuSQOqNqhIu+UJJ8ZjSlztLCQgi
         KyQX8+urEYTncadphhXn944ry1+L1oAbRkRT0fSY5DkpsApxgdJxYtWMde7R9OcYzb9M
         /rlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935904; x=1798540704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qT6RTSXj7qT2qSlZiESEb9H/AIQoSHOPhZ3YtR+obY=;
        b=CNFpnZh1vDcdGzG5NzOZKcvT+amaFv7R0IfaTnugXaRIhtI9s5cq/OiC7bLBWImfny
         ovmHBq1s1IYNipoNvvQ/oFJvAAKFx6YPML9ObPL83L3qyt6xku5HybjTJOar4Wz3iajN
         pW85wa4SonkswRtXqxz0Oj4QpdWMXZAZOUzpjgjFxfFumCFF8IWxAKr5WNfkqjEcIziR
         89UBfMkvOtdepW0o3pLq5hXRz//vXlTiitv8QildWAH327t9GL/Y85HQBCv15Yuf8VzD
         b24YNnSs3OWDFdM9aFdk4sW56MSUTXFHNQthpCt42UHhfWq8nJ+OmvH6OsRPGZRtDYqL
         cenw==
X-Forwarded-Encrypted: i=1; AL+hErG8kzo7Xh3GygzqwMxf/aUVn/hpNDKVksQjU3MBDy6HgLlNrNKp54M8X8gUiA1TvhgKIEkiPWi/lTxE@vger.kernel.org
X-Gm-Message-State: AB4q+uHXmrtzMnsB8QDG6CW8FSVqHcda1O03swZG/5BlK76Eu7If7wq8
	GSJ+GM5KMimlsTPi1Pa8S5D8GX4Nt4SUNuKlziwI+g7G/hesa1rq1Nautwxz+yDNTpr8MtdTKbG
	cTCI5Dqg=
X-Gm-Gg: AZFdTZfO0ylJz2PgbT+YMevbmJlxzkZxDN34io25s0sLo2kaC9QLO68foM672UYcJ2X
	BLTbzjRHTmiQRofZRf1x1kw7Z2xz2Ds6VdKITjm7qvYnUTWjnlSQNbZJLIXTRPwITKjUcXIig2/
	ivyiV8zwKnmPB58+FdI/G4X0vqbnyrwx5Qatq8xL3VwPDi2VcEb7LNHQ6djbq+Jl7GqPSjWrFeE
	y7+8z/YRcd/5ivPSDb19QqYTTGoX0zN9vDVt2ZypsSBLu6+ttQVqHW3fFAg7cuFjVqt+uWd5DFN
	vOYOMJg4yUpx3ktsKUN81bKfJcFtUD1d0/InHbl/rAksMlsJRz9AC+zynjl9ZqSouKVujV9C9pK
	6VCLdkEYXh0MItXHQGT5qfoWTKR/SXlAtviAB+WJBO4atGghdBkDGz1/+51vUhGkP14fHkjDeUd
	s59VWDOdCpzkEVtK50GuFkTFKmDcOg4oO/AGrbZr7vwh3Xo7yl8XHnIbB74zDaZxPfkt1y2Kzw/
	Dcr/ajOwifVMGARlQ4U+x/ZhWG8ZVpJoVQ9ERcFxX9gkSQDAD1rxJm6ZUBmDREjMVX39AzWbIlR
	ukv3etr+VmGR/0yK8+ADoeQFcTeokmzq30585plVirS4A90OW3Qaxt05TrBm85AD/64H5+atYPj
	Ta6PIpUAuw03oVLpS5jgfS+ijk3kFQRjoDD1GQMSJ9t+x7kbk1RW8ENIffDJUJyE5W27odr0gn6
	90qL5yG+g=
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr28552655e9.31.1797935903789;
        Tue, 22 Dec 2026 02:38:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm8220576a12.22.2026.12.22.02.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:38:22 -0800 (PST)
Message-ID: <96c06627-c15f-4b0c-b90f-3b33c27ec059@clyso.com>
Date: Tue, 22 Dec 2026 11:38:18 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 30/64] ceph: don't add caps to sessions whose caps were
 removed
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-31-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221075220.308494-31-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max

On Mon, Dec 21, 2026 at 08:51:35AM +0100, Max Kellermann wrote:
 > +	replaced = !ceph_mdsc_session_registered(mdsc, tsession);
[...]
 > +	/* unregistered: try its replacement */
 > +	if (replaced)
 > +		goto open_target;

In handle_cap_export(), retrying with the replacement session leaves
the inode with a cap that the target MDS doesn't have.  The cap id in
the EXPORT belongs to the old session; when the MDS evicted that
session, it dropped the cap with it.  The placeholder is then the auth
cap, the dirty caps are flushed through it, and
Locker::handle_client_caps() on the MDS drops a flush for which it finds
no cap without sending an ack.

I reproduced it with test hooks: a file with dirty Fw is exported from
mds2 to mds0, the IMPORT from mds0 is dropped, and handle_cap_export()
is held for 15 s after it opened the target session, while mds0 evicts
the client.  v6 then takes the "replaced" branch and adds the
placeholder to the new session.  syncfs() never returns:

   still waiting for cap flushes through 3:
     30000000001.fffffffffffffffe Fw tid=3 last_ack=2 wake=1

The bug the patch fixes is real: in the same window the base kernel
hits a KASAN use-after-free in __cap_is_valid(), followed by a soft
lockup.

I removed the "replaced" branch, so that this case is handled like the
rejected one (target = -1).  With that, syncfs() fails with EIO in the
same test instead of hanging, and umount returns at once.  The tests
for a refused placeholder, a failed placeholder allocation, a forced
umount during an EXPORT and an MDS failover give the same results as
with v6.

Thanks
- Xiubo
