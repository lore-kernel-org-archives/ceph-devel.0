Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188462;
	b=efAmCUDKYe7fvhl27UP0sFpdRi5HYs/3VW4i9ZHGkht26TdrkObMJeiYEWKIibHHz6HS
	 xkd5p1o6ylYskPrNW5Ogj3gw8xQhumzzc4A9o4fVRj7ghgGo4zw+fxCshfhEs27x8KSHF
	 qQHT6e0U4TwnqTZb1wPGGd37UVU3aZznTzCeVi7jvoyKo1PGpt2f+zgkcfhBMLpHvSKBB
	 B4r3fyn0q+s/xeH8p+Rmp7T8KdzE/e+A5B/z4Ss8CFjFn/3eAqFZ+tt7h1n6AnQtp8F80
	 i/qi+eUjXbYy8HTsz8XxHKilPm3bPkxJyzlp24tKDSHf23OF+CfHXUnwwnaipgQ44Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
	b=k1jfthCYoBA0A4PaWOmibKqXzGMiEpEMWZTr0D3IBkLWgRCp+IMyHjoAe3md5kLHeSH1
	 P3q5x2Eh/v1QJhJ1AZ0Hye/yWeQ/e+SvJeC7u71neCq3kqFuAV27AYX7+Pe1EAtdTCI6h
	 FRiDoUUstzlpoCGfYzQlGkv4m0RQWqWG+GzpV680J+/jRmx8FDSXKX6O92Do7xqYovmp7
	 y0DlUF/ahpLZSUMzzGDjMzWEfxJ0tyUABfjco+DbWA/351axC7SN31sBWM8OzJOydjISv
	 FaAJQ56ZziLjItRD+kKiYi9M0Gih4ysmlkXHLuvXi90FJsLten0yE2UNxLcMWcYO9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qk87XKfq;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFB6606A31F
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 08:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qk87XKfq
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1579078b9so329967f8f.1
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 00:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798188460; x=1798793260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
        b=qk87XKfqTJUxuew+uKymUxB87OnZroROKwK+qdfkkEwi/SC/6quNg61R9+rtJZB+gK
         Qyc/e06I+S0KNBkclmqPWfH+4F5OhSfDqP2ll4PvPo1K9JNpoMQel8viDl+AX/ghrmUP
         9pBP8ZJLrZIJZHnukLqCsTm7CjGHuw5EWfQxP/8VxEu+1CIA8W82LgHLhVm30qCLHp2U
         6ZZQ0o6eZ6SSm+znWYlvj4Awthv96tYS7JakvZKw6KdbNzoluE2Z8GyCJXX48eDJvfvb
         H4BidIBW+2LYAltyOXSyPtJZn/6LbXeNYo7uSU1sX3Bj35VkdjZMVo+Mctz8B/90+/sA
         g8JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188460; x=1798793260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV/mkHmhd+sdp++1NC3WkyD3XBVLWHpOtgL2srerLpQ=;
        b=lEVkSj3iQbOYhAO/UBT+vPr4Gw1F++0FHwMzdBKqcBpwIXrrWMNcLKKCFBkVXzoXGL
         l3voeezfO3GzxSkOQCJ7YUi6bRKQ54FWso8YtBAzEUwWKnM4HdvY3rkxGUZCbPuX/bb7
         cuPqBuMAzwn+B5mGcQmB+NhcNLy7b0fw98caYOUZRSyWG8wLsAxAx5BIV3okoy+CZlWw
         I+jUW3KcbVvWeKTi26NNgFqzwEhqPW5UMqqkANcoS3dVz9VvCEAcOX/XUAEyQAgwpJJ4
         EKb7RMQ8zrmGn664GeOscyWHN3D1ZxbYl6QLHRaDwiAzl06Sh3OWHAIAXIKM54jAoU19
         Q3iA==
X-Forwarded-Encrypted: i=1; AL+hErEPHSsNFgmWfKjr830W2Aomp+Bi93fWORDHn6lu9E13OIEBXu96ubgV0J2Ap7hBqBEOJ8xysSvOeXQ2@vger.kernel.org
X-Gm-Message-State: AB4q+uGjytWL/R4XL8tLlyC9/ifrCmDm+kl4DIzwK23PoWJizv2OABtm
	4M+SKV3XmpH55O+TMUvFYpMPcTA1ep96QABg7rO+5bjBknM50e8O1qs4XeFh4U/RCNM=
X-Gm-Gg: AZFdTZeIIpKuTmw+duyLyOOV8FC5zkT0mOnsiGed34XutRnsMKz26cTLFBVPTSdJQFn
	gZFaySxv0WbiSAwI1ZMRBgdOLLlCcIgW6yfGraSuqGLGUxnhKQ9ftdvOZ1NCFP9qtzeVGNIy+YR
	guFbB3OkaE7wUrZ+xdwjGh5wzINMrdRdpbxuIw1byHi3/HH9AUMeIosFGPo/V3R48hK/vIfGdnK
	t+XTKguadP8C8F9/SSrWm00o9iNBiJ4EYvvkm3TKMFHfQ4haUR33kOpt5aqVV8f/1oyIEAlVy/l
	A2y02IeuDw22IkDhz+/o5N76qP3CcN0rHJWP6J5O1VrejSpR7T0qckkefrqNTCEf4hc3cp+0Q4P
	7lFFCA+lQUob7gEfqIzkXvcPVFeViyfFy3VUBG7D4jdbTUoSp4daSVw2qDavv4Hd+/jajV+wmzp
	PvL5IPqFrPPNQzDzHrkil1A+Q4SKjIZk7M1NDDkQV0yjEvUNaqi5tVIPxn3ucfj8W0/jTR7G88R
	FvpQKbDTSdtXb/rYYvBsDojcfB68NjvHz0jgNoVeFgoxC9k5W2kTC7wPzeP3aeM5iUxaXqbcE7g
	OKRxA+ZLvunkiY+BVYXvKQZHK8YRfgsoWhWdYvXNxcvNC6DXAIF73L2cQlTYrvjDgqr2l1g0WyW
	fiiRKHrZeGCNOXIhr5EeV00zHcb/qhEBm
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr176660385e9.11.1798188459919;
        Fri, 25 Dec 2026 00:47:39 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm15596215a91.11.2026.12.25.00.47.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 00:47:38 -0800 (PST)
Message-ID: <33566cd5-fc5e-48e1-858c-0513b147e963@clyso.com>
Date: Fri, 25 Dec 2026 09:45:00 +0100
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
Subject: Re: [PATCH v4 2/3] libceph: add per-owner abort context and abortable
 helpers
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
 <1798075920.6B2C760F.000.4jvrv40J8Vz4DjK@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798075920.6B2C760F.000.4jvrv40J8Vz4DjK@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

I missed one problem here in v3.

 > @@ int ceph_monc_get_version_async(struct ceph_mon_client *monc, const char 
*what,
 > -	req = __ceph_monc_get_version(monc, what, cb, private_data);
 > +	req = __ceph_monc_get_version(monc, what, cb, private_data, NULL);

The async requests sent by send_map_check() and send_linger_map_check() have
no abort_ctx, so ceph_monc_abort_ctx() skips them. If the device was the last
user of the client, ceph_monc_stop() then finds them still registered.

To reproduce it, I mapped an image, deleted its pool, stopped the MON, wrote
to the device and did "full-force". The remove returns, but in 3 of 3 runs I
got:

   WARNING: net/ceph/mon_client.c:1409 at ceph_monc_stop+0x21e/0x280 [libceph]

which is the WARN_ON(!RB_EMPTY_ROOT(&monc->generic_request_tree)). The
requests and their messages are leaked, and rmmod libceph reports:

   BUG ceph_msg: Objects remaining on __kmem_cache_shutdown()

On the base, "force" in the same test waits until the MON is back, and there
is no leak.

Finishing the leftover requests in ceph_monc_stop(), in place of that
WARN_ON, fixed it for me (3 of 3 runs):

	while ((n = rb_first(&monc->generic_request_tree))) {
		struct ceph_mon_generic_request *req =
			rb_entry(n, struct ceph_mon_generic_request, node);

		WARN_ON(!req->complete_cb);
		finish_generic_request(req);
	}


Thanks,
Xiubo
