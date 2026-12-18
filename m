Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596737;
	b=M6RnvKH0qlrJoRllsAK7u9fdxYI3Ozbvv772t4yDyaAOB9YyJzJTlDMs/PF3pW8mvwyw
	 N0uNy4NVJNLNHndGvJ1sqsHpeNkXIwUhJooIAjic8Ti8r/UX/uaOxa1DrNoPL5NTOBB+u
	 2YPD+8vk/GP3v4MxKWfd8sxlSLBPLCA39KtwOyiZop3xN+AdiiYSt3aEZ9VMEdI8o+6rr
	 5/ElGesJ2EaQlkfxeFL5Idw2kEwW/R0hhQviwzPhrQ+H2z/Swo5Axtz1GixGThNbGd79n
	 KKpww7iiIS27OxdTbNxGqXOPp1wD3+3dttQQEs01rP0dl9JYDac1tQm0tARqUnVHH+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
	b=k0GAnKOxezwFnJ6VFNNFMVMtubXk71XJdgeW/Z4q+Biyl7VYczQbTUA0QpHHkMykwbLy
	 dkRU5urnNz9rfJo8OlCoe8em1fwaHGdFIu6u0RxUW4/Bz2+Am7dAFAU6UptkjEdygAsEC
	 qUL2T9o/poyMqvJJMyC5X0qzI6jxl3ZjCA1VE8jEtIA/ndi3wg9MmCmgNu+lCShDRGtC0
	 VOkrQ3L/Ju23AfVxhuWRYznzI5i9njH7u87ZGlwz94/okq0r6xSKSZxbBha9mMKjc5Z0+
	 vbEzn1cPBKHZZAKneT4+hXLzD2OjKQLdnnfCxpwmGlri5Tbk/JnSd9EUlPDwp0ZEExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ql3+SC83;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B77D606A695
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B77D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ql3+SC83
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso16218545e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596735; x=1798201535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=Ql3+SC83iWBcyY33YHlJsshBZWGFb5HzpIZGxStsHZ3SIdDYqN2qFQs848BI0yUlgc
         Ct6X9yKxQttoBsDlkgmIWtEJnyRWj5zK8U64uzEp7/dZUA25he8UpXNYLTnu+hoRSiL6
         n+33pdpwvdzpaEAByXclmLM+28Rzo/hq3FN1miWdkkGC2/MPnFCGxBYtlP3cCmPG1cCe
         ycNHqSYr67TPnmO7w0H4y7sECl/FFtKEiLyHauPamNbtotDWiAII6hxAthHi37QW1uhu
         KnSC1sH5ma1QTa0J59RtFP5N0iHHWP41c2XfLmOW0mXUWKP/audOKNMzQ/Y00gRcGDyD
         MmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596735; x=1798201535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=i7VeI+VNzKsev68sryDe/CLBs56Dn6ENuMd7KsE/8PK6cxysDcZqjRQBrqK1zWztEE
         2vrTnw2KYtE3wCZac/DcDwCL3jUK70gNI09Fi5lRR1pX6grkmYOKEsRG7HdQUees6/4E
         0DA5mGtUpeY3IxVn5bhv+hFptCfU9LbEjR2mONkkHlEmooOVqhX0WMzXhVT+9kbqQiS2
         ZL7n7cCYz3KyRcaRutixhMaYcEl6gdu7AcxFPheaFdsd0nARMyZazk0n0mJFxYdJgSQV
         ZNJcI6v4OPWrcGr4BJW03jgqMpwV4gSKhUuVkb5I1i8aMgWq9JUR8V/YJBr/Xf1TQ598
         cWrA==
X-Forwarded-Encrypted: i=1; AL+hErHBEGXFIdfncVB0eze/3Td9+LvTk8WuctJUnqf9WcA/bz6qYMF3y8xOzQBWG/Wgt8XG4ww7kFuZ1X4P@vger.kernel.org
X-Gm-Message-State: AB4q+uF7hRuIfDLx+grZ/lcUyTHOFt3hdByukM9Otq9HcRWK06vpa2aA
	duoXRCz7HXPGvn4Y0Yx8uw/o+UffRip4fk5CIE9OurjOIHo+OXAsq4OjK92Su8pkwMk=
X-Gm-Gg: AZFdTZeuHZn/Xs/dSR0iJnuZd93RUgXkeMRZM4c5nu5ToMcpVCmd4FRyECwNfH5fmfm
	5mAjbqBocnk65z3XloN6knBWEa7zqSMNHEtIRfnouZCG4itDdSJcAQ29L9JhEtzOfgBU+1c6dBY
	6HUFPzIPbzb00x5nTnjiTqlTS5i7o6pnwG0XOaiO3SemgJtnSXxYD//rjVQyPqCzgi+x6nPCOfc
	DeJI4EfBmOYzy3wVZT7mmOspjsMtFfs4GvBLq24A2FWZvJzQrB+PynH/lro09miM3Nhzj3qCnlp
	3RA1jPYAGZKOglzhG9e1WCMcFjbdmRO+flafnWgqhzvDF0AhwpH7XsBSOPOeXG91oqRM6pWhmL/
	pcJayZdYf52xKdP+uQCoHwIefyASAXyvNCxUlITDhO3fPKWP8Sl3IR7bE52CnesbhTanUL8gkBi
	nYIp4GyUFWjt8Jmssd9fy5pzCGilqSxQZUgooWx9MraFpqms/i2kXSCwF9KFT/JnJAS+qYOkEQU
	aQTIOozuUXv9lj6msKpRg+FFw41UPs2TBloTC/AfaE8pae03NQ6/Pyc8/UCh0JIevJHn08UJzTa
	/1h3mCA57BDgInBnO0T/NofBE2YdM6qRbmik5DFhWZLF8IkZ8SlgP1YlpgFXl/gC5DR1vZoEamu
	VfFqKqV49N1uxClGe6hSovF+/PzYsDqVqDN/zZSgHtL8yyWwpl9A=
X-Received: by 2002:a05:600c:3494:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bda5f72c23mr32135365e9.32.1797596735559;
        Fri, 18 Dec 2026 04:25:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 03/51] ceph: don't take the root inode away from the mount request
Date: Fri, 18 Dec 2026 13:24:37 +0100
Message-ID: <20261218122526.3429257-4-max.kellermann@ionos.com>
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

open_root_dentry() takes the root inode from the GETATTR request by
clearing req->r_target_inode.  If the MDS sent an unsafe reply, the
request is still registered and linked on the inode's i_unsafe_iops.
When it is unregistered later, __unregister_request() finds
r_target_inode NULL and skips the unlink, leaving the request on the
list after it is freed.

Take a new reference instead.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..d6fd7a241491 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1157,7 +1157,10 @@ static struct dentry *open_root_dentry(struct ceph_fs_client *fsc,
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
 	if (err == 0) {
 		struct inode *inode = req->r_target_inode;
-		req->r_target_inode = NULL;
+
+		/* still linked on its i_unsafe_iops after an unsafe reply */
+		if (inode)
+			ihold(inode);
 		doutc(cl, "success\n");
 		root = d_make_root(inode);
 		if (!root) {
-- 
2.53.0

