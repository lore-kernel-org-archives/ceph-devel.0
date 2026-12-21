Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839585;
	b=SuMdnxUOT+hzrh/P11SDQJEcMYE0cvzzgIX815/riy/zosPm3P+JzcAirQR2bkf7cssU
	 e15nsS7xCESJPxqcPeWux5vae/tElHGGfuIipHfjBrxlCU7OFCcLFZVipDmH5N4KLXO0x
	 7h3PY5usVEG2dzJxetrQt+93P9LSBr+yGJpKeNRjVuwmOEM47nt863fHehjoJrh90azaT
	 c+lxPIDBIk2/ZQ2N4PTC9IVdFMsLe+Pfy2xTcfHwj2BFNjUyBpEBeo31cQGicAQ+Gp/jy
	 dO3wriqJtdRuXVsklQ1N/Ghmk/Rhn2/8EelB4ONqbMoPDjAvVYJWLCv55kepzjYgC5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
	b=YeG2BEnn1cVvgwzXSLqbXorzpnSwR3VORiHNc5THU+87XyfVwnZSH1SdaJhO0jtBUyfQ
	 8i7nepJHYA5HyqeUZBeZGXcmqJLeyUShfDevQY8k7Mb/iLCGkDxEWGysq6eH0qP9FlQNz
	 ab9/Pq6GNTIlgQnnYhK+2s7egoOJlbYPj6EgKzm4+TW2bmbqX31EH02XPclJIf4jbedbC
	 tXN15iWfTfJTK3rUGrl9EomagqDdBvwC6hDp5nh92Ms8HcKVo1W98/rJ0fOqF+8EycwQd
	 hunjLn7myIw+UyNipH6dUOOSPp1k/sSL1LsfusQIdv/gR5rVEcTjIz/7Um8XH3Es3vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=d54+H5Uk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953D2606AA4B
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953D2606AA4B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=d54+H5Uk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so27575015e9.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839584; x=1798444384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
        b=d54+H5UkUNOyjE+E6p7t+YxubIyQDzqpJ7IQwtWNXMuwQK19cVC0jIaVRrjHwBrS0H
         1HgeazAw2V7oQYpGH+btwgW/j17LVMfhGft40jOS3W1EXkzG9k8ArVQ8OI0Gs7Nhp6DK
         /xj/+9EoBH4Osv8wfZ8IOb0NjgmSodjK+5WVG7CbbV40Pk8h70X+QYqjHOldcj1p0g0o
         yEQPNe81rGN1aSvaWs9hBLuM2IJ07iAB1MAn7aqKReoy9aNXMdy3NMGSsSR+QzsTRUmB
         yCUSTfpqFwH58H9Kn0ERBA5SQIs9PGXqOZ2Py8+xR1ebpvHr4kulAm1r4Payea1N85yU
         2V0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839584; x=1798444384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/mGRAmkvhVzQbSqpZ303jCAKblO/m5fvgiTqwJBlyE=;
        b=tmzxNb1Doc4Z6A/3heTi0c58ZcOjINlj5XObb+pqMeV4z/hQfbjL7L+WOlpfUHg9+Y
         FlcCJRN7rEkrVYV5bT/HiU0hkzQ84Bgy+rROViDhZNCgKXaxKHbwTuYGOaM4lcGpWqPT
         a9HWVrWR/JVdzy84Y9HUSvhndi9l1GTiH/PzjYN+5anlLf9lKttpSs019YhK9sY+y1nj
         XqLdKBiP6Af7eKm+aTJuM0UR5YJk+bxJ5JjLwnlDrIPPIXoat1Uu6tc9q8plzc9U8Vj7
         hT+PlNWR2kXX1PqocV/PpLbS2L3lKXVj963LMSI9AqR7CnkaxGtYhjV8ltmtu5uhvjEI
         aXNA==
X-Forwarded-Encrypted: i=1; AL+hErE3vZDI2bNZgkWDl8rkXbUyknxW1fsmPY+z8uOxtMw3t1N+x6LMiZ1gXtF/M9txXTpGmnRNGvRmRZq4@vger.kernel.org
X-Gm-Message-State: AB4q+uHGnMxBVPoWkI5RtfwFnO+RO50/c44WFYg+kdIjIuXQb4ls9+U0
	j5E+HHmKu4+c/LKWR7PSLnxMoYFimsnfmiC1N9g2jBhpR6CHz98PCpRrepETysFnfAI=
X-Gm-Gg: AZFdTZdKZoYU56Lvs2B7pTBPhfj3Umdf9hXVDtNbd9PsE0XAqdN7NHhmmspk8KPUURy
	5yWsmqkLXVFFinowt1mz3KoSx6yUkVA59vzQJI4q2QWrpxxAsJpK6MteaTN1qW8b3R1UL/2IkxH
	YRSbZ/ugIBaRSissbHbNwTP/xCU5e9YbRcZx57KTf9SCgNM02nn442OqtGSphTkb+Vi7W9WhRZR
	2glgI14p3A7J08m56cnH1oxQ4/ABi/+UM+yshv1XCs/HjbEVY7fAiG78WvZG+h2HVo5LAxxvUao
	sm7NG5akErDs7J0DgGkNFg0EnapqcFFaR5TyslJTebu7c6oGpSFjLTi/ttd96T8ebzuofyDy/oX
	5+b03Dy4/hDw8cVOvLXOpSRxozIgWCORiZddt3Dlp/QMtxmkYdEiAGzBzG9s9nsmfYzAzXQouuQ
	bHr26iwfI74VAU3dwrYFe5h+/ZdV+L3rt46e3a2JeQW4cO9ZZQ7g/iJN/666h+qqiykLK1K4awc
	88G5pCxYFyZ7aPfgSL+SYttVSIR6m4K1OQ4dzMKLo8OHGZkD4cIG4CR6cBy8lIexhAcRbuPJIOK
	7mm1xA0w5osnelw7LfiUH+9ywSSOYWi9I22Vx/Vt0O4T2lq+1oIjyuSTEDn5G5RZa2j3KgCYcXB
	28EqaOub95fsXXR2uUyN3uUKUyoXvSacGOVToqWYy3yp58uAzU2nQMJd4/xlAuRZIKglT6sA=
X-Received: by 2002:a05:600c:4e0d:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdb7308528mr83106945e9.5.1797839583971;
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 54/64] ceph: don't reconnect sessions when the client is fenced
Date: Mon, 21 Dec 2026 08:51:59 +0100
Message-ID: <20261221075220.308494-55-max.kellermann@ionos.com>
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

send_mds_reconnect() reopens the sessions of restarting MDS ranks even
if the client is fenced and ceph_mdsc_close_sessions() is tearing them
down, or after a forced unmount left them in CLOSING.

Skip the reconnect in both states, also when they are entered before
the connection is reopened; afterwards, the teardown closes the
connection when it unregisters the session.  Check for both states in
mds_peer_reset() as well, and don't let check_new_map() warn about a
skipped reconnect.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- don't let check_new_map() warn about a skipped reconnect

v5:
- also after a forced unmount, and in mds_peer_reset()
---
 fs/ceph/mds_client.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 03df4ec4f409..dc87f1d2a925 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5528,10 +5528,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
 	/* s_mutex -> mdsc->mutex matches cleanup_session_requests() order. */
 	mutex_lock(&mdsc->mutex);
-	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session) {
+	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		mutex_unlock(&mdsc->mutex);
 		pr_info_client(cl,
-			       "mds%d skipping reconnect, session unregistered\n",
+			       "mds%d skipping reconnect, session unregistered or client fenced\n",
 			       mds);
 		mutex_unlock(&session->s_mutex);
 		ceph_msg_put(reply);
@@ -5572,7 +5573,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    ceph_sessions_torn_down(mdsc->fsc)) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
@@ -6285,7 +6287,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_unlock(&mdsc->mutex);
 			clear_bit(i, targets);
 			rc = send_mds_reconnect(mdsc, s);
-			if (rc)
+			/* -ENOENT: skipped, e.g. because of fencing */
+			if (rc && rc != -ENOENT)
 				pr_warn_client(cl,
 					       "mds%d reconnect failed: %d\n",
 					       i, rc);
@@ -6356,7 +6359,7 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 		doutc(cl, "send reconnect to export target mds.%d\n", i);
 		mutex_unlock(&mdsc->mutex);
 		err = send_mds_reconnect(mdsc, s);
-		if (err)
+		if (err && err != -ENOENT)
 			pr_warn_client(cl,
 				       "mds%d export target reconnect failed: %d\n",
 				       i, err);
@@ -7502,7 +7505,7 @@ static void mds_peer_reset(struct ceph_connection *con)
 	pr_warn_client(mdsc->fsc->client, "mds%d closed our session\n",
 		       s->s_mds);
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO ||
+	if (ceph_sessions_torn_down(mdsc->fsc) ||
 	    ceph_mdsmap_get_state(mdsc->mdsmap, s->s_mds) < CEPH_MDS_STATE_RECONNECT)
 		return;
 
-- 
2.53.0

