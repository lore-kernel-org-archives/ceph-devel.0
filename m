Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526837;
	b=gkOz5NXrPvmXh2ItDaU2byjNarQxjF42QNMRBk9xcpqrTxjhpU4kGzTUpvmDu5VNU9eH
	 8eyZg/D4ZaxDAoiU6M4JpLcleibmyuSYPl4TZFsn0UMEZ2GLUGtJvC8G27o5ddesJIXrF
	 cdYh8zq79bxa9cHtxo4ZcM1cz+Kxaw4OZTCaLxxtuPvgeieTswfTQhPJarPIwWCqmX6wW
	 GJ4UC8jOkU1UtmoROi5ElWLzSqoKWgVdGj/lYL2PlQln+0KKbAxU4+5lfz2sRDlPunywU
	 Zovm9vzCBNHcoJe8SjD0h1nr49bZlf577EzavIp4GLrXiPZty1CzG/HgKHZX9JTa9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
	b=W5BXaMMx6fs4MzrBgh2itwqsJF/rkqR1b5fDMdXlD1qhmkBThpMJ6qP1cI9scgDyvdyb
	 m4BRLqcWjjy5O7R4zWRh0wDlkz5yArDk9KTDKIjtsEPa62xobbN68h54x4ZfgdeJE6nNF
	 Gzbev8vJ/tyuA2+FKX4cC6W8MNvMViMzhmgZzDnT2pNbFSDnScEQWvvK5qeD0jqB8HUsA
	 TwhzCxrWxc3xPZ1i8GgzC4Nh9eQjxba7FkVQdrxdWMIH9ZUWFIPBk2cpGLghrwwOY5qIs
	 94eR/89BB44kw0wwoagY4s8BTPp+Fj6Suen19L/s8BOiewBvYweRpyLQa6dCSiveWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Q5L+66ud;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DEE6071D14
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DEE6071D14
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Q5L+66ud
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso657873f8f.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526835; x=1798131635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=Q5L+66ud2qY5J3R6165evR71xngzPllXbQvPoBcvLz37RylzS/oflZ9u6YJyna6oBU
         MytD7mHMExKOjNjwHoH77NG4ylXkhM7rJ+zb4WjoyujJjlH4PELOXs3PRYpbLlf2tRPz
         5CiYHdWQjkTH/bHkx7OeqjrhE0QhLsxh/QD/uWsh7gOsj1WdqexqK1mVU9mSjTNxOEju
         S0SwuhGbQbefoOx4Gxa3WUEUPkFc0bO5OpD4hQ9+2YeXCND4SM5J2cVn32qvES3FYRYU
         Ho4CnLAqaUon0oAonM6GRmc0k0Jk3L9LDFJ8n96DygtQDsAYYNEwaSvsbZ6aMNBiTFa5
         OKnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526835; x=1798131635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=vBjuXvtmakjgBNzS8t3JyWBjYmNuFNN1YC0nTc9NXMZIfZF7mJjT4ZKRER/wiCxR3M
         c+orz0XQAd2QoWTyZq7WzySRmcwVmjYc57IXGZ1t02rb6Bk1Z+Z2FOQcI2HfO9DBolaX
         rKLxojx+iKgFfV0rCkUFJEiwi/x6eBsz/Fa/lRuDu1T0fl4Ec5paxWizirmDfai/Wtyj
         DlVlrmroNrwR91nD6+fYxRPNdy5EKKV2wu6CgBh7vSub305bBEpw1VKqLgGt2Sa752XW
         BdiYJwEYLpCAhNCYa3jNMqOTygLDKUh73bK9smDv2XdyioRHstPzgNRFLRs3ln39+Ws2
         +1Uw==
X-Forwarded-Encrypted: i=1; AL+hErG8rCiCnEMj8ZWDrtwLpoHHYU77c3iGHWrbNvZ4wH4SVYYjmDu5x8jlkqzPyAULuWNkQjgdBOxJKeGp@vger.kernel.org
X-Gm-Message-State: AB4q+uEOwvQZETQT9DWjvfoNlsz0UXNVp/u0dETorpLz5Lpm02xg/pwL
	AuKIpH0wJ71y6hEMY9jOrsVk6Lek5qnFK5mwIkUSLrDB/5iL5gsaHraDR4V79mm2dtQ=
X-Gm-Gg: AZFdTZdXrhwVxXs5MoqqHe53H7x76zVlQw2dGJfwa8ENFy993huSIWhAYYaODBpdg6Y
	U9qWc/qFE0qwyo7OmuiE1zGvFjt8EaBq9LQQ1CCcX/RXVjp1pD/XIcVioALf5B9TrdQwVaZTVFw
	TkgcjDshRIUcpBy7Mlt3Fdhnxq2nN43bMMG/359XbWemgrZri5cj4rugGfxNWI67RhCbT+8V4wV
	10d0w56ytDKJJpHOO0JpACbmsEUbL/iakrVyFe0xsgGN2RaIJhr8Bd20jXeW6h/8ZfoRN88WFuC
	h88FCttaO7pzrzYdSry+SS+REf1Lnks/5fNJMJB8djZrH21xiFDlwnxDfB/MziUN550HAarenRo
	eiIyevJ11WiOLYRRZCzb4M/IPFKZcS0CafYsCS59hmqvrbLNRkBOGHV2nwcQgnJKp0vUfM9En4A
	4ZBwymTeZlxkxf+sEl0w1bqHwiXP6bZN0XVP3b1opbISpASlhOzvkrAV8Y12ry4ddXU5MhmD/Bf
	KC/FCL1xVrkGEfYmig9pdMiAL4cmh8zqL1BPa8xN/WPdmS9JjIOEIwvJ/artLKwC000om1vErwz
	pwLSqkNkdGZ12u9nKqPakbM9ZjAdbDACgvs8y0UIlpDiO8/ceKQ+K8TZFlFDLcbivf7BCogQfK6
	6vckxIeb3REiVFME0lX5T2I/Pf8g6hQ9IclxIXwjTt1hTSg38AyLG
X-Received: by 2002:a5d:6f0d:0:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4ec1df53157mr4591139f8f.57.1797526835520;
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 40/43] ceph: check the trace length of snap messages
Date: Thu, 17 Dec 2026 17:59:52 +0100
Message-ID: <20261217165956.2732454-41-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6cc3806aa401..9df597f16bf2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1044,7 +1044,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1070,7 +1070,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1086,6 +1086,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

