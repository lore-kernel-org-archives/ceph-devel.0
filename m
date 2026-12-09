Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776344;
	b=lJ1xpToqXCox8EvrDb3/cH58XSVBFOO6uaTAe9RTg9yflqxmdOmBC5eoUWcBsgQ5jECp
	 rKbox9iSmBEb7uNmKEgOgKMzBhn80TsTv3ushKeu9uND0ubKvh+KeVS7CJQOBlh/p/gZZ
	 MoZtnMLpQvmYeFC7Qn0Afz0WHVEwOqUeyGJDK8BDZXIzz2j5anEPPfj6mYEXaSukadVKO
	 Vo1Y4dDCLhNXm3fX2m5et9kcIn3Glf0PT9Adbs/fewiRl39JSI7hvizhcerGTyhMs0q7M
	 VuQZUWwVOVC7GXVZze9h2fMpqvDo53avLIXp1xDKC3oEFadE3UtUwXupbP7bToNFYAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
	b=R+4CFwU0olT2G1dIRn05wsS06EvXhhfFM7FTa8sPxNRWgt9qvw7vG2I3FItbsaXurAYF
	 iKkLs9aecaRSmid7cULoOokGsdlADvY1rNlDBHyJmL6Qxg673OctkBtZOIgWKizfMGVV7
	 xkT0fH1jvI+2HjnvBnyHXMJbgDxjy4xNJUVBpeLzs+ZEQUOKE2E848ZlIxMlEwVvTkSCD
	 aAmVM7Gc8ORbxgXjs6KdrWbTjE9W9Ta5EL8jsLAisswfhl+NZyw7aS79oq8z4iS9GFeIz
	 PhCyZWAFH7EeuAzQJgVzBhQbD6DVSBTzAdE8SGbleZAISc+UmhbvgFVgb+SKBBlOCFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ILx8o106;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45915606A32D
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 00:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45915606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ILx8o106
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c54f99933e8so48875366b.0
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 16:32:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776343; cv=none;
        d=google.com; s=arc-20260327;
        b=Os51ofejagCTx8B0aDO/Yumw0A2IC6RN+A3luuAJAzCC6xd0ZnTzOTkIk2QEhYyxKI
         5Kg7fL1uHGRNFPGZHIhUAgxfaymgRTRIG+z4YXQzUSYFMQTSeXCu7IZQrHGRG9KhU7b5
         xRLC8f4ivH2cDoi3sBr56LluMMWaJi28IF/s05fEkU+M+oIan8eGl14x44rmqNlsX0OG
         Ly8xxcycHcWv4PbsS8ptxTFy2Xrh2usUaeXFh946AgLQbwAO012J/44VWUiXRnDPIuCd
         ocS+dnkb2YDp/Ez4nLvmhu0lYK9k6sAfgz5ltqPNzBi2Df8A1OXhk1oBV6TnXN2nmHa/
         Wihw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
        fh=nTBzzYLi8seRsIS04f1kekini7D245wmUS6YAtolhak=;
        b=lSa1u/L/9yFB5XQChxmAnGfwjHNq92RgtRHeyAXABXBcTUPlj9Kh0QIhxfKOWgAu7g
         xM241jB/50IgXTq+WlB4MhM7/b018Cpz2p6qDx++wVD6bOBay3TMUjEFklhEpnuZinzb
         2ArIUhcKom5Ga0j2z1K5i3Pu2AmQvjmjpJA/IGlS7kTFOcejSN0R1UMbekGYYw3yQCZe
         dd71/MOkIOAe5t+Qs/ipViNRrZ9YYBAiGJdcTcSBOFsG95nnRB3T17pLbFeKxwBzO8wV
         D3eaYIQp3BLNLYd6SrqlXh/z8b45d0L/O6UJPwoMii/rIIWE1+/aJVspT5WPEjqCDK0d
         hblg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776343; x=1797381143; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
        b=ILx8o106eHpzpE2YsKqoMqMReEAwd3Gdl0W1qtevbtYWLJwPNcQfhGR43L8UqPzwqf
         vY9HCjKdtwYkwsZelueFMJFTam/rnlXrhnM1yCEW0c3zVcW9m9SSM02zMkoU3YCekGA1
         z2JasrNyU3ijOmwM2GzWXwjTxL/AFDZzJ3hY48kZXAYcgOf/SwloXo4SgShi4ooVoSnC
         FsjTpyV5tFqRcX1yLc3cBEf3TuQPJaKVDI2jQEKR3QdyQIGN43XGIW0ezbENu7GRNU7i
         WXLMqT+FiajPLEpStXAJ/FFvesuq8VCWcm+NAQMSGG9iy2rdyPjtaWReDLEVPM8Dn0YL
         14tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776343; x=1797381143;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
        b=UvBBCwQj+OBYB0cGNvnNPa7SlCjZLTXJT9+wlbiMhQ6Xuk9wfaIbkw95WiQF1EZ6jM
         tDmNXviuwbX4LhOxkVN30ULxDD/W2bYGRJG4WcFDRS7c3F8XR6yeS3DK69mU+KEFlO1M
         yHZs9CTt+A2gei0ekSu7Txa9/7Voyc3TGJnT1usS6DPYbYKfQR0F8ct2N3MZZgE7LJnh
         J5h/+KUjHbW7ExnfWRigDrK3gLuecO+rWZ9f3H/vamtphGsQ7UkicQnj6XxQNNYy9d7N
         tixb1jovY5nzwwkARK2QAbQ7qsILNUMY70okQOfRMEjFG0FIkztn+3j84KOml1irYaAz
         LPEQ==
X-Forwarded-Encrypted: i=1; AL+hErH4mTWLGoN2KdQJZXSn7hAxu4jFT6UpSOy6itvjDe4skVvdFDWRgHu819vxd9y+DIVq33yvi7Q1vNeZ@vger.kernel.org
X-Gm-Message-State: APuU4Z++h0VNH5AFxkk15X2QZlYkqLVWJwol9TWb7IJuUVYzmkJzIu+S
	qvOprVw3vIYhuOe15YSVRQO9qjL8stZrdYS//iIB/At3Xcrt4Ieugi/DvPh3Gvle8+Gz6w97Sgv
	anEXOWzk/pgn0LJZsfkBOZwZGdacMSTaY3sFm2PQaaQ==
X-Gm-Gg: AZFdTZcPXfpes0ViaD4Rrn7g2UVCn8adQsl2RPry7bDGLZiAIr0gph3zEX7T73S2yYi
	2ezD3t1Pk6wsQ+5Wxlx0kRRR++slJlK29Oi5PlMtFCK1EZfmfIfvCSTvT0xQg0j9XJRAhwD09W6
	i3GEo4NhYgZnz0g6NfN+7Mq9cmPeTw0WayJF4A55TpKISvgjMJuFijI9Bt4N+PhOqrda8NHXswO
	uE5z3F9gF4fxfLlBSekClQzt3/O+RBOKeP36238unjFn/DXfvnBBa5b7FUM6IbLxilrR/7I2k9G
	ZpIA3hH9hGO4FByIfGNM6wQgumA7C/Ln6TwgZLHK7s90joy0Hga0WJzFdzdNca8TMKdJls82rIr
	Xg6ROJvOOV+jgs6kZAYESrj2QZkdCrf9GoK/47fEPtOzcVnhq4jwqGsLz5cN94oQPwpHJM73hJA
	4e+4lCGaX2VvK90ys2Jr6m2kGz0Lc=
X-Received: by 2002:a17:907:1b0b:b0:c55:6530:eff0 with SMTP id
 a640c23a62f3a-c55962d4bdamr103337566b.47.1796776342732; Tue, 08 Dec 2026
 16:32:22 -0800 (PST)
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-8-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-8-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:32:11 +0100
X-Gm-Features: Aa3M54rOOo0KWVReDeq9kqYlJyWFAWTLvVwv96qR1DVg4zYCIYI4-9FYyeYjRz0
Message-ID: <CAOJNxR+3MkeCYvgJ9fTrqOm_LR8kF8bYyeRGqn6gUTz1_CJYxQ@mail.gmail.com>
Subject: Re: [PATCH 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> The state is now reset in get_reply() before each reply, so drop this
> reset as well.

Not tested: like you, I couldn't open the keepalive-timeout window.  It
is the same reset that patch 6 drops from finish_request() and
osd_fault(), and with that patch get_reply() resets the state before
each reply, so dropping it here is right.  No Cc: stable is right as
well, 9d813c0e303e isn't in a release yet.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
