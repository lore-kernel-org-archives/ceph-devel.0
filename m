Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189716;
	b=1X65HXdGLjzDGkiS6XqzVVHAPaO4rFq2fn3Hk9x1QUNCg1jUp1CLLZzle2QDJxIBHe0E
	 mkm7k5Z7Vk4z1P4vOcS2TujG3FbNGl1o9xo4VkDKK8eq1l3rVmo1j1MfrbPKveWqusgyt
	 WIZ1g3ujTUxCSqHj6OSsmAQI3OeKEf9+SKj2n1IItJKEn6s6tsJ6b9Grf1+VxjNapGVaF
	 fcodb7Mc26QE1OhBVsHCigYKYghiyOuGYEeHT5n4SzZmQ2bIrRDr8uferox/XzLjrFRyM
	 QwM2b/TEngdfGpdgwfII9gWEqQCDYx20YU0OX8brrRZq0F8wDv89GD5BXcgCT7Y0ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189716;
	h=DMARC-Filter:Received:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=ky9I3XFSBHwKa4GIfYHNQ5pDZwlDCBLiJt4mBdNd+pc=;
	b=fOYWNTa8WmlPNCUIMys7Tla0Fb6Lxf+J1KVDMGmGwzuvWF0BbvEuVz/PT4kRolGxLxew
	 eR4S0S8B37u/iml4NfrQCBcj3KtFZx+O1KvEOje7DmwWWkOBzUexVz5ScvWpxgeUMVtDy
	 6RQmDFv07TeNndOtEqzi3acxJWH9wInhdtVWmyJgrDZgjUypz3eSJ84Np6yK2OIuke1HW
	 UMRcwvWKgRQ8TFaA6Om0QKeF0By67HJJkhnKjYyq1oB+yy2+UusLsU2lLX8z4Y6Xr1KiN
	 q5V9+bXj92xv5BYKSoE6qb1/J28poQyJY9GHFNJ8oJTaMcKRc1+v0s/2XVzN+chpLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0221A606A31A;
	Fri, 25 Dec 2026 09:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0221A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from [10.40.125.248] (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwfzG4PdDz4Dnw;
	Fri, 25 Dec 2026 17:08:26 +0800 (CST)
Date: Fri, 25 Dec 2026 17:08:26 +0800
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
Subject: Re: [PATCH] ceph: fix inverted condition in has_writeback_done()
To: Xiubo Li <xiubo.li@clyso.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <1798080023.6B2C8616.001.4jvtPy5Ymnz3jSw@fangwg01>
 <1798187268.6B2E2903.007.4jwf4N6XYKz23p7@fangwg01>
Content-Language: en-US
From: dlzhangak <dlzhangak@isoftstone.com>
In-Reply-To: <1798187268.6B2E2903.007.4jwf4N6XYKz23p7@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 17:08:26 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2E328A.002 by FangMail milter!
X-FangMail-Envelope: 1798189706/4jwfzG4PdDz4Dnw/6B2E328A.002/221.226.109.28/[221.226.109.28]/[10.40.125.248]/<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798189706.6B2E328A.002
X-FangMail-Outinfo: 1798189706/6B2E328A.002/4jwfzG4PdDz4Dnw/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798189706.6B2E328A.002.4jwfzG4PdDz4Dnw@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2E328A.002/4jwfzG4PdDz4Dnw

Hi Xiubo,

Thanks for the review and for testing it.

Sorry I missed your earlier v3/v4 mmap series — I'll drop this patch so
you can carry the fix along with the additional nr_to_write check fix.

Thanks,
Daolong

