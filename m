Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162371;
	b=tcc+VrIJOyKVHeIDDtXmD092TubYbIdHUsI69AcSHzrOL3rBN5TAFyFXlZt71TJH+ywH
	 Wm5c8L+dYOKTUa0YZoRPQSlvk5vIXUGkwJSjK+shzc5iEjc5kYvHF10LgafscUjDwPT5L
	 isHi3EykDfooBGjAEQSYz7pPCQDR5utKaEnJ51OYRR58bV07seym+0QIxsCQ0gLJkYIBs
	 N6m5E29qfIEAYpP6qf7hZXDUahd6aMSFWXnFgSrUiI2v6LnbgDPxVRB81xHtx51zD2Fsl
	 Qwvlh+t8BnOL/RbwN/KqqJF+80v9vZK1SzbGa0sGvYA0zQm/0igCv5HPfctTdZP6Y+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162371;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=6RWi2aipJ/dd76BwRU/IPXYTW8zj4lgRz7QyZSOHxTo=;
	b=txEf0Ri/ofE3W8GQtb4062bbXP/JTQpD0NbzC5KOq3SZ+99BsS+EK95yYt6EapCX1tZC
	 PqwUxXN/gGCcSbTZ7iwUrHtZ3GNeUbvbtoIuMU0l+OCkQCXNu2GenVFoiljc6slN6Wv8G
	 2whU7lNu5jwh7j7Injir2ySI4/lTDAASJs9cKdLK6MNxu9sCqfKTJ71outT+8L74Gb4ze
	 MOzNCkw8VC/kzT56L47rvJEtTq73KsH89Kw5xvENprZUlO9vKXIQrrOTXQAAkkTn7QHbx
	 2vCMePJjIxWQgJ7EgZoWn9m82tSD3HUpRsAW6R4eUnTQ+3FTefeBMSxS08xkjiSQpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8ED606A31A;
	Fri, 25 Dec 2026 01:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E8ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwSsN3pl5z23ns;
	Fri, 25 Dec 2026 09:32:40 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Peng Yong <ppyy@pubyun.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: refresh stale truncate_seq during writeback after concurrent truncate
Date: Fri, 25 Dec 2026 09:32:40 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261224072034.3448371-1-dlzhangak@isoftstone.com>
References: <20261224072034.3448371-1-dlzhangak@isoftstone.com>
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 09:32:40 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2DC7B8.003 by FangMail milter!
X-FangMail-Envelope: 1798162360/4jwSsN3pl5z23ns/6B2DC7B8.003/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798162360.6B2DC7B8.003
X-FangMail-Outinfo: 1798162360/6B2DC7B8.003/4jwSsN3pl5z23ns/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798162360.6B2DC7B8.003.4jwSsN3pl5z23ns@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DC7B8.003/4jwSsN3pl5z23ns

Hi Peng Yong,

Thanks a lot for the thorough review and detailed analysis! All four
suggestions make the fix much cleaner and avoid unnecessary locking in
the hot path:

1. Using WRITE_ONCE()/READ_ONCE() on ci->i_truncate_seq for the lockless
   fast path under the folio lock.
2. Dropping the i_truncate_pending wait_event() and WB_SYNC_NONE
   early-exit logic (which also removes the dependency on the
   has_writeback_done() fix).
3. Moving the check into ceph_check_folio_before_write() and returning
   -EAGAIN when locked_pages > 0 to reuse the existing -E2BIG
   unlock-and-break path.
4. Adding the third OSD scenario (object DNE at truncate time) to the
   commit message.

I have re-tested the simplified v2 implementation (20/20 trials passed
on the stale truncate_seq reproducer plus concurrent fsync stress) and
am sending v2 shortly.

Also, thanks for the pointer to Xiubo's ceph_fsync() fix
(<20261219-ceph-writeback-fixes-v1-1-8acecdbadf26@clyso.com>) -- please
ignore my duplicate ceph_fsync() patch in favor of Xiubo's more complete
series.

Best regards,
Daolong
