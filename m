Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016530;
	b=QFm3e9zYoE4zM20wYUljt+HoloTEpwkhe0TkbOXPoF26QiahqIXklcU3vS6g8yoUHQdw
	 ws2dSulqQpMERgJF4SY1U/BhuH6hYugWMKPYDMkx4ebutQ+Qd9n8y4pq2mMhHvxeRfZ6H
	 tIwBlBpoOU6ri99Ec1O7IL0NtZKd+w0XPBPdDeLnHeib0z26mnTFn1KsEYoaxIVyrtj/R
	 ISjmcMmK9KZsVtkBnuhQjPXYESom6SdzrQzNgfkqoCGk+Ny4vDg5unnvPklHwsW+8k+yb
	 evPQ5CDCgY/+xnIxdUt7zTRWeZZfTuC9YZ8S3R+Ziixltb/xERBdDHENAndwCrvtyqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016530;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UXQANbRAd/klC4ijBOWyE2UVrJzyxgOI+wEXEOwdALY=;
	b=b0hA22qkYnRamrGQphvityB6I9aAF91Oy4HVb42b57XTJNPt+kzfHLEeUVtSQdBYgstZ
	 VgwLP+qf0K1UPviFOy8Au433DVXh1vMr4XNbCYBy+31Cc4mrEDS6OwyogARmuzpnOdrzM
	 ZfcYKJiIcMiMl/dueONPersLgumk+R0bdwFmuknhYwufb7kKUprAoVs+8jMCsVwvoZiVR
	 2bhnJeEbxzkPKZJ2P+zN33hfjlYxRrqqOOqDOzG2qkhL7+MpIjcHrekQdHzXv13Lj/Mid
	 TD5PGJeLIjvlf0O9lm5HqvreLXOQ5smXmjCxtahxkS9BPbfJxqHDeHH06u2MYPkQwSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WJm/J9tN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36669606A31A;
	Wed, 23 Dec 2026 09:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJm/J9tN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798016529;
	b=E8iSexCQrRrfxfgqLkxnpYvYpy5gLnczyqs3fJ7joTTCQMeSSJ3lBve8xZW2v7vnoG/D
	 cfBaSRD1AOE+u4fudfTYKGsIs8Rb5EERnE0dwjqe7xN9zc1DxWurCaBrKv+F83Z+XXDyP
	 Hm511XigTGVe+nOgt9deatewT/7+yzhpuT4MGrh3TneOIjRgVrQABiZOeVsKUHg10XAPD
	 7VGn4NDXQBGn+WL9/Fh8aCPPIE7azBbQUoKySFVqftEs7QYEIWnAzZuDM5lKqR+JJRPHq
	 ufyesi3iXV+SFg41M+vYcZOirAhpIM1rwdkMEsWjhdtMUmFFoHgnZWyTrCa5i3iBC6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UXQANbRAd/klC4ijBOWyE2UVrJzyxgOI+wEXEOwdALY=;
	b=C8C5jbfYvNeWyFmZVJFWbeVe498zsRtndyAJBa1IUm8XtU9tCFOrnCAUea2+0Jm8yZJ3
	 O5y0UChPhk52+aseyIC2Ms7yu/NEO92rKQCZt8U1+V20WDry9o1v0Mwi5r0JBpqS5dV9T
	 Q+Sd4YcI1ywfUVBcnwNtuZkhc0AGkEulQ28K2BV4k8IPowqUuQW/KU5e2c+5NBrYoEvuH
	 63TStTRrfwtHP5MAKy2qjIJ0zyIHwMGFxLaU/4OizSSZW1pwsWjFwlWH0R+Xa/8oHnTyP
	 zT8tYl1Af5v2zzps9XG3Lu9ZftYs+l92sHW7g5n8IkdedTCZT270+Znh37FLeQvvqKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32DA61F000DA;
	Wed, 23 Dec 2026 09:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016529;
	bh=UXQANbRAd/klC4ijBOWyE2UVrJzyxgOI+wEXEOwdALY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WJm/J9tNhdYNw6C6MToYlHyXkWdI2JvktcI5UaeDcRFezvd0cWWdCfaKKEjzgw46f
	 ecSd/WISl2NzzwjJwATkROtHh/vjki8LEUao/0U5tpaQ6iruznjtpcemP9W84ztVCS
	 Yq8zWjJRckX7zJVxRYXqfAM/idOX4JPjsLF5uE7T//N0ChLcIEP7hFJ53zy2yf8YKj
	 AFfaxfFD8K/8VvV8j+rE6CcjDh7ak4oT0sfWcal/jHiPfknWAfiE5Fl3KJpeOm2w1Q
	 /3mNAmLZ+XfWdQNwud31XWiobcZ1uz0bfAhy+7BNpBOTndnI5w4WMG5k+Z76jNKOs5
	 2YDLDQ4XEaipg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8D5956EC3;
	Wed, 23 Dec 2026 09:02:08 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 23 Dec 2026 10:01:04 +0100
Subject: [PATCH v3 1/2] ceph: take a forwarded request off its wait list
 before resending it
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-b4-ceph-fix-abort-request-uaf-new-v3-1-72a73b04e011@clyso.com>
References: <20261223-b4-ceph-fix-abort-request-uaf-new-v3-0-72a73b04e011@clyso.com>
In-Reply-To: <20261223-b4-ceph-fix-abort-request-uaf-new-v3-0-72a73b04e011@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>, Sage Weil <sage@newdream.net>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016526; l=2020;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=zdcux0jAt3OR1Q5JbBZFL00Fx0TJVPgI8OX59ep4CRI=;
 b=4FmHYVuxczujP6NzPtPok+AivnZlhqC6D0zSEFcJSOIgr0vUjZYNsZnUKc1kFSuoLnH0l18T2
 lre3ksdXis3Cn7iQhH7cvyS9cx+A/XW8/nPaDjkEKY+TVKHIrpoHAvR
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

handle_forward() resends a forwarded request with __do_request(), but
unlike __wake_requests() and kick_requests() it does not take the
request off r_wait first.  The request can still be parked there when
the forward is handled:

- the forward was queued while the session was being torn down, and
  the request was kicked and parked waiting for a new MDS map before
  the forward was handled;
- the forward is a further one, with a higher sequence, for a request
  that is already parked.

__do_request() then either parks the request again, adding an r_wait
that is still linked to a list once more, or sends it with r_wait
still linked, and the next wake-up of that list sends it again.

Take the request off r_wait first, as the other two callers do.

Tested with fault injection (a test-only module parameter that feeds a
forward with sequence 1 to a mkdir parked waiting for an MDS map while
the file system is failed) on a KASAN and DEBUG_LIST kernel with
CONFIG_BUG_ON_DATA_CORRUPTION, against a vstart cluster with one active
and two standby MDS daemons:

  base     "list_add double add" and "kernel BUG at lib/list_debug.c:35"
           in __do_request() called from handle_forward(); the mkdir
           hangs in D state
  patched  clean; the mkdir completes once the file system is back

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..74f694425a69 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4476,6 +4476,8 @@ static void handle_forward(struct ceph_mds_client *mdsc,
 		req->r_num_fwd = fwd_seq;
 		req->r_resend_mds = next_mds;
 		put_request_session(req);
+		/* it may be parked, waiting for a map or a session */
+		list_del_init(&req->r_wait);
 		__do_request(mdsc, req);
 	}
 	mutex_unlock(&mdsc->mutex);

-- 
2.53.0


