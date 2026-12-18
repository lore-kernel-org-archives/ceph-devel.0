Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596760;
	b=NdQwKYzBL0T5WkB8RomDrXfwkEJ1HM0XWbkNapPIlbDwKzvwSGU2J2dYZfmEUyPw1fzn
	 /QRIqofblyYvl7rkNmYYH6b8nhS/PSoSufrJ+h+1E58S/gwqafKN4eTlC7CRj/xDTm8Uf
	 e74qDqsmWYgA8kKQC0gMhvXTLBdk6oW3LPhEiS7y7w3HAyREeZbl9UMBv47lwx/moVKfu
	 0EY5V8WAsfdT5bPmh7hUUv9R32QXM1S5XuKU1xTI4G79mEoy6D3HrXkoHt5My+R5RMjXb
	 GeCPW8k6VUck7RqC+Cb3e4t7WdBwlZP7pr0e2tLivUXQqMSGqAKi4grXkBrKRAc40/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
	b=r+HUkSdRjPdCQMeBUtwXP+4BQjNNVG7FRM9J8GQAY4Gg9/1K07m91vf3LzeLv+XJt6Ns
	 fm4oSEMoPm6kQgOwyPoMOmfIy5GW6G7wRF1K2mDon4+1ITzLhi0bBTpxvmJ8h/m6Lx/t1
	 W5QznniG8zSkNHFxGf/uUgbzEuAs+pQt4h2QH2OueVRGkGnQFosWqrG27S4/FYFWH6JhR
	 MpH2gvaJHijomtua+Xa1l2I2zPyjG8JB9pHx6TVuKsTlVaCUMG7N2Jzw1PLjgZGMRp1hu
	 tINbCsbXB8fFDPuQSbLfgswlXFTJ0VrroALkM8sT5/m4/bXoRjfd5JVPa/dszPff4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dGDn5kbC;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE996606FABA
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE996606FABA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dGDn5kbC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14942695e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596758; x=1798201558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
        b=dGDn5kbCzBoABN6fFDRopEZrFiWi2enLYUbbs48MOOSMj/2lHk4sgukMDGPlwGw8BG
         OtOOGLY6gdWg9Jl0RPD/o+xcIuTz9s+Q6kJeuTJYARAY7OzE52Sqb/Brc9OEp53YFKgf
         K+VIgn/ZDWlAKpm+4rfVUpeVpdpFTtwUwvPpCddCNRAn+HR7ACFluihnFJeb7kxJxwDF
         ShbG904Y0UAz16jgRionC5IsUgy8SEYkb8GpOZ0Jkln+2gl7FWZaZc9tnohKZjpYOKko
         XH1ynMb4GcS+XLBkaGBqMxxFBokedf5EIBHRl1oube9nmEFAFnaiCBN75ZSzp+2UMbNF
         c24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596758; x=1798201558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
        b=Hj7vCaGcFq5Mam1DnziO+83D/TefD3VYfkO+4L6Sg2jfkjGQTpF3W+XNehrucg/4hA
         5Qm8L3kpnBaumU6Rs6kCiSlG61F275ZN0COZLUZQ8tERdhbIJlG/nHDpN2l4CSsVo2tD
         15PpBFCkXFE16c5u1NfhtbroH3MyCbH4g4/tRtejbt4hsvYh4hppQ1EtmHWOGlnROkik
         NS1XdaBmAevhf8+mm+Y7A5FoAa4j7Mhas/feumMNokDt5Pxe5B6cmXQDlK02a3ntIH4i
         LCy7ToBxCHPDU1/BRhheQWXFPRUl532hVkpyrBM+NmuR2Q4FMqkXJKQjGCxBPOR62YEE
         LrGw==
X-Forwarded-Encrypted: i=1; AL+hErFEWNj6WeZHsrVo838kp/SHb1Ubqxtn6E0hpVGZQ4gX0mh+7Au5BEXyH+vc++bvYZHfrUWiHFY1eihC@vger.kernel.org
X-Gm-Message-State: AB4q+uELEBll02ZvbG5hZ6S4ob8njya9kf/qHIUZ3qwnLgSDUXpi3AVc
	pnkUOcgzHA7/ALlfHRe8In9Q5yVQ0m/1qZjUDnj58T/Nlm1vChcePV2zzhkVJ6iYic0=
X-Gm-Gg: AZFdTZe8yunj7n0t/pewQaL8ebvkqOoOnQio25tmgue5mV5tbn2MnK/Trs8ZVXmu0c8
	WUcOYAs3Woer0sqGTP3/QifjvyBGAonIOYkHxFWPtBKD7CEV60FXxTkCXV37ZN4Ivt9kePi3md3
	hNy4RKbvk9fhXp0iDPez048FRD3ltdZjlnYQXJLpvh456OXgIRHY5IjYpMXZX9k2YNd9zg8EiDq
	QfPH7eQdAuEKJ9OW/tri6UIwcAfPaFsEvm4nP4cba8f53eQIKWt8KgvpyXqf+62TOaQIMEdtqwn
	aq9dYGISKZRXfNqTMToTLJWJ/DI4G6+sfMQ1oo1VzfmInappO9c3lRn9F5YmK19Vr79teQzo5k9
	pWaRzHsVlGsATE8cmJ6AnxNOp2LKG9QayPVuTwE473hVYbvm9qaW5WoXeAxDvTbFnFC/khcHPMp
	usowclxmMSHGjdwBnwOGBcZACdbrBLCiS+esrpPtfXtCQm/DG2PjYsVS6VqBN3RlMTzrpRDYWFG
	I6ZFG7aRx3RTpfPnIoci6q5NH/10vZaWnIq6vE8dvdqD9JpoNUyGlV0xlLG4oQZyS2Y575RRu+3
	c4PQhepDG1L41xTgSdo7cGvmn6pVzeYiqhgm4K14dLXrFeOEhd5ZkN1G+8BFQGE32jS/xrFNGEn
	I/oN1LvvINEfNiEh1OHMrLFoZN94Jg0JjQOblLU3tXww4jdp01CzM1bu9xTZTiwdgVZxd181L
X-Received: by 2002:a05:600c:4f46:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd9e069d07mr83675725e9.3.1797596758318;
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 35/51] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Fri, 18 Dec 2026 13:25:09 +0100
Message-ID: <20261218122526.3429257-36-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_async_create_cb() skips a request that completed with -EJUKEBOX,
as ceph_atomic_open() resubmits it synchronously.  But __do_request()
also fails an async request with -EJUKEBOX if it is forwarded or
kicked to an MDS that is not active or whose session is not open.
Then nobody resubmits it, and the inode published by
ceph_finish_async_create() keeps CEPH_I_ASYNC_CREATE.

If the submission fails with -EJUKEBOX, release the directory caps in
ceph_atomic_open() instead of running the callback, and fail the
create in the callback otherwise.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index ea973eb80e61..06a1383ba16b 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -637,9 +637,9 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-	/* MDS changed -- caller must resubmit */
+	/* the MDS changed after the submission, nobody resubmits */
 	if (result == -EJUKEBOX)
-		goto out;
+		result = -EIO;
 
 	mapping_set_error(req->r_parent->i_mapping, result);
 
@@ -677,7 +677,6 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		pr_warn_client(cl, "no req->r_target_inode for 0x%llx\n",
 			       req->r_deleg_ino);
 	}
-out:
 	ceph_mdsc_release_dir_caps(req);
 }
 
@@ -1001,8 +1000,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
-				if (ceph_async_create_published(req))
-					ceph_async_create_cb(mdsc, req);
+				/* resubmitted synchronously below */
+				ceph_async_create_published(req);
+				ceph_mdsc_release_dir_caps(req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
-- 
2.53.0

