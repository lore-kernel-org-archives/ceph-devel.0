Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839552;
	b=IvADjs4z8kFlgSnLpRqr9h7FVkcCLoQZakHhzEIiIxD7WwsUnpmU2hEbZdU6Ez0RuB5J
	 UcpQVhUHVn7r1qRkBTqVVVJ0O4qklsnYK2xpSeHxleN3pxc0wVdXhjE3k4OVxF0XzdHFD
	 x4y9loZYtB/9WLL4IRLgJQFbB822l0bw18j+FzFUz//nbtHnkkqU2NNULsXNgXweOcrfD
	 JN9xVH64SWSav9dbf0wPBY9kEHT9owKA49h3ZmjoidDN/aoHnUPgmooj03tS444D9i3Ut
	 QhTv+pIKx2TDK1NlubJPv1TpbZ9WeOBhprdqIaKDBdRjnV5m89DDAfdBKg/BFPwVk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
	b=QotBQXavWGK0yvJ731y3NvqWQf6jhTgr+7mnXl7DnenTz55Uw2MtoU9sV1LbUsSvUTbD
	 lPP6l935zCkRY0Fuq0BmQeKKoXpxNC/dD8pcpaTDe+eco758ZOwVB3TBdAbhVb9IetbaC
	 RGo6RHKcpJRKOLF1Il6feHAvQ7K4vYlcWAHQe9rvtGa0blE/Am2rHaaXBbvZuUD9uYZa4
	 cp1OrIl67JVy2CkDqf9Z4OPvE1JOdzAzi5vkOLdJiHIojOq87cSJv+qS0sAhEMAftiH4Y
	 l34/oYSIzoO9fMIhGwF3bdMEYQeI9vEWSihCKdDONFN8GZRNwrCdl0bzZBKnf6fF03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bfyJrZJK;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435F3606A334
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435F3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bfyJrZJK
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef23c94113so880658f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839551; x=1798444351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
        b=bfyJrZJKHl8lOgc9uUfGrgb2W+eRnH702Jp6bsNZ1skCOSXVHm3C4nbR8vrrQosO1H
         /4/07Y+wMcGL4crtDyHpGsrDK4PaXVzpjISuVf/zMpFlr7/t+sOlSuh42bRLcC6j9WaQ
         sOnMVrZuI5wcEvBUHNM0M5aTf0TyhntrF7LeJHQvZXLDvDeIfywCnmKzDBndYZWpNRTA
         kVucD4IPTNzN1PIOPv5E3gMNoetnUQ0BypG/gbJWkAIRZe2KRDqgKv5exjYICe8BA7y9
         PfeUbn1zFRSVXif2ivRPuaLgVXxUNJn3qLLGT5vWMjh0wWTrMU5VqRPAxOViosb0zi2N
         GPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839551; x=1798444351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PaSp81jG9cgJpIAPNEmoU6QDHWGNQzLvcLTXAiVNAU8=;
        b=cKZM3LFdejLZdGKzIaLgTlh3GVR8AR9GDHvDtx31P/vNVC+f1OMeG3DGvFF/anB35+
         G8rxPFGGaTGelXlRCyk4rMXK6yRnFbWWfVrE20mE8HqiuzU47le9Ee2ow5DuZKdnpdJR
         uOIedsyg8efiMGBCn/QHwrNALM2GyDOVKcpclyorVbp5+qXo9Dj6VzxVt77kTeIf1QA0
         xj5dDL5L2jM3mjC8JqXhbxe8wMK3Gb7qCwZLDHTWiYkJ8I9z8RBfvIe1q2ZGQJ/4KOi2
         vkBq2caaWr3jOwAFTKND7SeokwkLu3fEjmFLLMjDcUA78PeASD8y57pKEvtddll/9o0H
         0FQQ==
X-Forwarded-Encrypted: i=1; AL+hErEvD7fs1LqnY7MFX7yl3l1/GIQpqLl3cMTTDKTlw9Y+U6drPsAxKTpqp/CSdI3HOKo2+gRlIcfyorC/@vger.kernel.org
X-Gm-Message-State: AB4q+uG+bBQCb/S5TamDLdXREgd/1TlI8h7t7xzTGFw/pPUpL7MuP+CP
	KzfuR7JTWEFgXk8I5kkpakVDMqdPRsvoj12LEwFays2npBZpO2jfN9Fpb43+1pBItFk=
X-Gm-Gg: AZFdTZcvYO1hlajyb6Ng9tIgtBuOB6rMK4J2Tu/J8/giaqmDbZXZ7H18jmJuKuBcGfg
	PWqO/AITuAqsKqaf1g9AzqInFQieiRiMOQY8OWn65dd8cIyoHy91SHGbk2Tcbe96rU8y0Epighw
	DBFyQlN2ScFFwKsjG9Hk485Wuw3hgY6rp9+vc6xFvn/0nnvcEhghzGtq5aOu5TcUlWocgliNfRg
	+1UDNp+SPT4qnR6hm9UAL6/qOv1IkOj31Sfk6buGSNKaaaZW3DkbIWhuhvWLHHJ9Ic2pdpHbPMm
	MQ3WcUaksn8ES81IjTCoEFEj2sId8pO2asZL8D6DJMJa9j44db8wfoQDMxZ1cTwx5eCbCnACrAS
	vsRqj+h9TIrAT54WwrIi7ooY7UkosLw+vtmdWr/RZJkjD41B9FjgQ62F2WJ4eMsAntrMhIYde8D
	Z+0Cz/uQ9F2LR9gBHyTfCfhgMlftULPX9hjUI55jnQ4FSE3W6+zC75piG5en6peeNY6wg6mC5lI
	JqFsgWk+u+OnrbGxKCzaVlE5i0vDIeYog9Auwa68qUUZsfCbOLX4/h2Ro0h8uPE3K8NsxUqIlDw
	UA3DgIHXpkKzXVt1V6RMxhWDSZsjAaf6ZW1oTgAlHCUISMdX1YY5rpqsi8ORMYd2ecv7RMQpBZq
	7v4ub7mokh3V9C6WPi4NyGgKn54wIkQJnXxR8gZ8XITX0782Tig==
X-Received: by 2002:a05:6000:2013:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4ee5318152emr12870863f8f.22.1797839550753;
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 07/64] ceph: put the layout pool namespace if an async create gets no inode
Date: Mon, 21 Dec 2026 08:51:12 +0100
Message-ID: <20261221075220.308494-8-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

If ceph_get_inode() fails in ceph_atomic_open(), e.g. because it
rejects a reserved inode number from a delegated range that wraps
around, the async create bails out without putting the pool namespace
of the layout that try_prep_async_create() took.

Put it, like the other error paths do.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..3eccf3b03ce1 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -927,6 +927,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			if (IS_ERR(new_inode)) {
 				err = PTR_ERR(new_inode);
 				new_inode = NULL;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto out_req;
 			}
 			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
-- 
2.53.0

