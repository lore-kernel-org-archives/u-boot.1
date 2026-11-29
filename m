Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FF5606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t6c+7Uie;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+BStYUI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F8F380D9F;
	Sun, 29 Nov 2026 06:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9aFdcmHZ86IT; Sun, 29 Nov 2026 06:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C409580DE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935308;
	b=biWWahPP/jRkaWVaPjVmzTrqLLz+hKO7PykTogwRmxxeVPeWg7No8pohAqBNe8RoN2eI
	 qAQy3292h5Ezu3d1CbPy04YDFLR0V3RkxfZLaz1pGRnXHxFpRcvLYOsUUZzNEYAlG289p
	 hVjRBCCnrlgPC4I7qY6r1Gi6KY8M9tdbG/3CKi7wuuMBDxz5569mmmR9QDb3WA8Vw37sw
	 CTLHHiSj2Iq4DASnnn+66+WfQGgiQO6KnXrDYaR86QzWzaFc/qFHbouO7E+dYoy5DbGQt
	 oHyd14Aemv+IylK1r1NbFBRU0tSLEagk0TrmTnaAKU5qHoH7pZkUW2DmMWJ9ldRN+Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7t0bKYxnABY2WkjWhFFhcN9FEy/LHZT1WNY3XDkM/8k=;
	b=OPOtyLa9LXnH7f1e+NlE2iKDd4HLxXgcfuuS19z/Je3068PsfrIEy8H39xDgPPTh80LU
	 F3ESdV27O+hgATEBxfd/Db3HKsid2imRmB+w/x7rPAn3RXiHNb1Y8uQpoMa5Qm5wiK4aP
	 h210EtxTSvyCecXlvZnThTF8+UG9Kib18r861iEWperk6IHc1YbTG0xPVfnA/SDIXCioA
	 f/JNll1PTUFGLxXm8wFBcddrHZIvVgdAU/bbsbUBBjYtXY8VRQR8gx5OQTqgmU5df7V/5
	 KTi4Ikr6kqywrpDsY9DoILO1STm5zkbnR/gGzNSBk+V6STGvfkejoXTI28O1jen0gOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935308;
	bh=7t0bKYxnABY2WkjWhFFhcN9FEy/LHZT1WNY3XDkM/8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t6c+7UieTsGLCt8Zopc4w9TUoV+xIRsczE+l2D5Y52PKvBz4v49VQLzZaeNJy0zZS
	 GFHQwmTUKmTBcYTnILLQyIzTQaJy4wN5IaCJQJIrgKSGjDPrvuv686GmFOdlrBOFJ9
	 ffc/bvlKMDdhZh1x1K3ErZDGRrd1TLEM2nGizDtlLaqQvv5XJQ80RdTvZSjwHD26Pq
	 Ad8Shb2z1t+MhWYez/jpm4wz4Pq+Vu5IyNf78EH/Ccc8YUTyE7GoulFW/oJdWH9Vzk
	 3YesjQcWKhgLvNhSYJqJnRTK932OcgGG9iNMNUq05/oUlY3GKO9b64F/AbEwf8uIXD
	 yO2BU8UCLlCWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C409580DE8;
	Sun, 29 Nov 2026 06:55:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CAB73C0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6A33160619
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YGp3EfjSiR5S for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7995F60657
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=S+BStYUI
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7995F60657
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:54 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-4bd734cf350so5344632fac.1
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935294; x=1796540094;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7t0bKYxnABY2WkjWhFFhcN9FEy/LHZT1WNY3XDkM/8k=;
 b=S+BStYUIz/+GW4H8A4CzKAaj7nClhM+4jLBNf7QiEQpYTo7RoeXCK7mEoE0/MstYYm
 Uuw68HqKjdrUV7ccqNWmz4WERJA6OObpJrCKm2ukUfXlDmfYmPQ10Ow6WvQAhKXqc88G
 r5dTEtICtS9TIZ14o4NqRCE7heMkoocKofbIpo2rW3AN5wAkMJlqUJoxHW770sujgRMn
 +bzi79Eg7CHi+64ac9+4R3svOZqnafLVFRm9AkhwuUIzf1ZI63nSl6XTemuNZFFLAVyT
 bUURoXFXdxfGTxzN+vkrAxmDauLfKGSC3mALFghIvXh77ZUtYI5NszxSE2x8zosyyyM0
 6+Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935294; x=1796540094;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7t0bKYxnABY2WkjWhFFhcN9FEy/LHZT1WNY3XDkM/8k=;
 b=eQX0z52YxpVGhJLB8+1ROazC2Gc3eHsXR2J1AVR4ObBQmkBJ8JE+xn7xanMoOKLXJA
 TgsH34aZ8KKd56GSCq4a0M4aAPrAUc6ObUQ7F4ogamRIXAEmI8gPZFRbvHEmcUpXEGde
 eu6RnTJjCudi3FXR8xngfdrqyfgL+jV+ocVCj0WJK71ot4MfdveAvdm+CZBkuKHl0P/Q
 bx5egFx1FAtoqmBL112ybQB8tLsaOvhmQyN7rOJCkBU0pGoNzI+1z2Eu02PzTyEV+SuM
 6WX0BYHnucYFw5SHyb27pjFNbL4lAb26O5Ex37oXfTxeZDSDo1tLhgSnteRWdd16ZnzM
 URtw==
X-Gm-Message-State: APuU4Z8/8/FQp4kxpMoF6c7m8fqF6I8KLvZ2ul8+6Ymwu4e2MWv4yJ5R
 lPNSyFMurnGRgFaxcKyWFe7ljTgdT9T3vcplTRSzjFolNUj14Z03kUV/
X-Gm-Gg: AZFdTZdtBC6L8n5g/i6r5pLbn6mF91lUTMUnUfs5N+0sfMttGcTY5llQoNXIeEjRRb0
 jrTTa/5UjFZM2KvVFW7zKlPMDaFzJY4AbInsPmiDc3q5AbzbbywAVG2oNTHsIxqOT0YVKRN90bQ
 czb+d2+j5SIo2U8tmd2pbhKcoeEj5OX4NZnxRoDaA/hVoHUa4H+fD+7VIjj2eljnuft9/lMr0WA
 dZlNMTFEr3u0pbj/KiC3R2CliOuqGHiSOkiddrG7tTyY3ghzCQRkVDMnUam+sqOIlsBbI+kAGQZ
 zafidlQtQ0ateUkGymCyYdDmnxNL+4ZMWsSuRE3vTYuCJpVQ4BN2c/nG/Bzv7nBEbAvZ3PqSF9e
 CrCtKL9xEXWBtmd9kNIKQnoe5BSuoVVRK7ILSlbHCCoEiZEnq7E7XmCtnAKzBm4HocPXV2L23qn
 MUlNh7gdMZRZc+m+sqzkY4+OFFL3RPPfNtqGuSuIj4qPPGVrbYDho3d1xYWFXbKdpumFsj8WU1n
 YdoQKSBSJOPQ46wtvjlLSZ/XcJL2VhNwEiiHmJnyJmBfDrg/ZNG0c+Gd39fBDKMSj9zkYevqXUL
 sgJMEkI1xWS5PFr6sSGmJ04mAlJLp7Leu4A7oyNQuO07+PFv5v4SNmht6pzQrvsPhwYiskGiW/J
 C1ES9wfs/k355DGvXWgZXq2v8IrNXjAeg1U7YjLYUO9eFy/VUUeOVgog6D3Xc64iA07bqHQAKWv
 GIxg3IJpiRsDo4maQYSzALKJx8Boy7a11VbVRHF/QcTqFz7K13QW2FuHqt
X-Received: by 2002:a05:6808:1394:b0:510:7dc8:5ff7 with SMTP id
 5614622812f47-57a0a40536cmr33478842b6e.19.1795935294010; 
 Sat, 28 Nov 2026 22:54:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:39 -0700
Subject: [PATCH v2 08/11] net: lwip: let UDP senders avoid neighbor queues
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-8-2cac7858b38f@gmail.com>
References: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
In-Reply-To: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
To: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UDP sender can stop its network interface after send reports
success, even when lwIP has only queued the packet for ARP or IPv6
neighbor discovery. The queued packet is then lost before reaching the
link.

Add a pbuf flag to return ERR_WOULDBLOCK instead of retaining
such packets. Carry it to a separately allocated UDP header pbuf;
leave normal neighbor queueing unchanged for other traffic.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 lib/lwip/lwip/src/core/ipv4/etharp.c  |  4 ++
 lib/lwip/lwip/src/core/ipv6/nd6.c     |  4 ++
 lib/lwip/lwip/src/core/udp.c          |  3 ++
 lib/lwip/lwip/src/include/lwip/pbuf.h |  2 +
 test/dm/lwip_ipv6.c                   | 80 +++++++++++++++++++++++++++++++++++
 5 files changed, 93 insertions(+)

diff --git a/lib/lwip/lwip/src/core/ipv4/etharp.c b/lib/lwip/lwip/src/core/ipv4/etharp.c
index 3092dc944ab..b2a3a364192 100644
--- a/lib/lwip/lwip/src/core/ipv4/etharp.c
+++ b/lib/lwip/lwip/src/core/ipv4/etharp.c
@@ -1008,6 +1008,10 @@ etharp_query(struct netif *netif, const ip4_addr_t *ipaddr, struct pbuf *q)
     result = ethernet_output(netif, q, srcaddr, &(arp_table[i].ethaddr), ETHTYPE_IP);
     /* pending entry? (either just created or already pending */
   } else if (arp_table[i].state == ETHARP_STATE_PENDING) {
+    if (q && (q->flags & PBUF_FLAG_NO_NEIGHBOR_QUEUE)) {
+      return ERR_WOULDBLOCK;
+    }
+
     /* entry is still pending, queue the given packet 'q' */
     struct pbuf *p;
     int copy_needed = 0;
diff --git a/lib/lwip/lwip/src/core/ipv6/nd6.c b/lib/lwip/lwip/src/core/ipv6/nd6.c
index 6ac414c0310..6157fda0b9e 100644
--- a/lib/lwip/lwip/src/core/ipv6/nd6.c
+++ b/lib/lwip/lwip/src/core/ipv6/nd6.c
@@ -2395,6 +2395,10 @@ nd6_get_next_hop_addr_or_queue(struct netif *netif, struct pbuf *q, const ip6_ad
 
   /* We should queue packet on this interface. */
   *hwaddrp = NULL;
+  if (q && (q->flags & PBUF_FLAG_NO_NEIGHBOR_QUEUE)) {
+    return ERR_WOULDBLOCK;
+  }
+
   return nd6_queue_packet(i, q);
 }
 
diff --git a/lib/lwip/lwip/src/core/udp.c b/lib/lwip/lwip/src/core/udp.c
index 23c2be27bd5..7691792798b 100644
--- a/lib/lwip/lwip/src/core/udp.c
+++ b/lib/lwip/lwip/src/core/udp.c
@@ -778,6 +778,9 @@ udp_sendto_if_src_chksum(struct udp_pcb *pcb, struct pbuf *p, const ip_addr_t *d
     q = p;
     LWIP_DEBUGF(UDP_DEBUG, ("udp_send: added header in given pbuf %p\n", (void *)p));
   }
+  if (q != p) {
+    q->flags |= p->flags & PBUF_FLAG_NO_NEIGHBOR_QUEUE;
+  }
   LWIP_ASSERT("check that first pbuf can hold struct udp_hdr",
               (q->len >= sizeof(struct udp_hdr)));
   /* q now represents the packet to be sent */
diff --git a/lib/lwip/lwip/src/include/lwip/pbuf.h b/lib/lwip/lwip/src/include/lwip/pbuf.h
index 5a4fc88b37d..92d94174116 100644
--- a/lib/lwip/lwip/src/include/lwip/pbuf.h
+++ b/lib/lwip/lwip/src/include/lwip/pbuf.h
@@ -181,6 +181,8 @@ typedef enum {
 #define PBUF_FLAG_LLMCAST   0x10U
 /** indicates this pbuf includes a TCP FIN flag */
 #define PBUF_FLAG_TCP_FIN   0x20U
+/** Do not retain this packet while resolving a link-layer address */
+#define PBUF_FLAG_NO_NEIGHBOR_QUEUE 0x40U
 
 /** Main packet buffer struct */
 struct pbuf {
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index bd68ac0e356..283fb38bbc8 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -902,6 +902,80 @@ static int ip6_test_ping(struct unit_test_state *uts, struct ip6_test *test)
 	return 0;
 }
 
+static int ip6_test_no_neighbor_queue(struct unit_test_state *uts,
+				     struct ip6_test *test)
+{
+	struct udp_pcb *udp;
+	struct pbuf *packet;
+	ip_addr_t dest;
+	ip_addr_t source;
+	ip6_addr_t dest6;
+	int neighbor = -1;
+	err_t ret;
+
+	ut_assertok(env_set("ipaddr", "192.0.2.10"));
+	ut_assertok(env_set("netmask", "255.255.255.0"));
+	ut_assertok(env_set("ip6addr", "2001:db8:1::10/64"));
+	ut_assertok(net_lwip_start(&test->net, NET_LWIP_ADDR_ENV_STRICT));
+	ut_assertok(net_lwip_ip6_start(&test->net));
+	ut_assertok(run_command("ping6 2001:db8:1::2", 0));
+	udp = udp_new_ip_type(IPADDR_TYPE_V6);
+	ut_assertnonnull(udp);
+	ut_asserteq(ERR_OK, udp_bind(udp, netif_ip_addr6(test->net.netif, 1), 0));
+
+	ip6addr_aton("2001:db8:1::99", &dest6);
+	ip_addr_copy_from_ip6(dest, dest6);
+	packet = pbuf_alloc(PBUF_RAW, 1, PBUF_RAM);
+	ut_assertnonnull(packet);
+	*(u8 *)packet->payload = 0;
+	packet->flags |= PBUF_FLAG_NO_NEIGHBOR_QUEUE;
+	ret = udp_sendto_if(udp, packet, &dest, 1234, test->net.netif);
+	pbuf_free(packet);
+	ut_asserteq(ERR_WOULDBLOCK, ret);
+
+	for (unsigned int i = 0; i < LWIP_ND6_NUM_NEIGHBORS; i++) {
+		if (neighbor_cache[i].state != ND6_NO_ENTRY &&
+		    ip6_addr_eq(&neighbor_cache[i].next_hop_address, &dest6)) {
+			neighbor = i;
+			break;
+		}
+	}
+	ut_assert(neighbor >= 0);
+	ut_assertnull(neighbor_cache[neighbor].q);
+
+	packet = pbuf_alloc(PBUF_RAW, 1, PBUF_RAM);
+	ut_assertnonnull(packet);
+	*(u8 *)packet->payload = 0;
+	ut_asserteq(ERR_OK, udp_sendto_if(udp, packet, &dest, 1234,
+					 test->net.netif));
+	pbuf_free(packet);
+	ut_assertnonnull(neighbor_cache[neighbor].q);
+	udp_remove(udp);
+
+	udp = udp_new_ip_type(IPADDR_TYPE_V4);
+	ut_assertnonnull(udp);
+	IP_ADDR4(&source, 192, 0, 2, 10);
+	ut_asserteq(ERR_OK, udp_bind(udp, &source, 0));
+	IP_ADDR4(&dest, 192, 0, 2, 99);
+	packet = pbuf_alloc(PBUF_RAW, 1, PBUF_RAM);
+	ut_assertnonnull(packet);
+	*(u8 *)packet->payload = 0;
+	packet->flags |= PBUF_FLAG_NO_NEIGHBOR_QUEUE;
+	ret = udp_sendto_if(udp, packet, &dest, 1234, test->net.netif);
+	pbuf_free(packet);
+	ut_asserteq(ERR_WOULDBLOCK, ret);
+
+	packet = pbuf_alloc(PBUF_RAW, 1, PBUF_RAM);
+	ut_assertnonnull(packet);
+	*(u8 *)packet->payload = 0;
+	ut_asserteq(ERR_OK, udp_sendto_if(udp, packet, &dest, 1234,
+					 test->net.netif));
+	pbuf_free(packet);
+	udp_remove(udp);
+
+	return 0;
+}
+
 static int ip6_test_dad(struct unit_test_state *uts, struct ip6_test *test)
 {
 	test->conflict = true;
@@ -3074,6 +3148,12 @@ static int dm_test_lwip_ip6_ping(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_lwip_ip6_ping, UTF_SCAN_FDT);
 
+static int dm_test_lwip_ip6_no_neighbor_queue(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_no_neighbor_queue);
+}
+DM_TEST(dm_test_lwip_ip6_no_neighbor_queue, UTF_SCAN_FDT);
+
 static int dm_test_lwip_ip6_dad(struct unit_test_state *uts)
 {
 	return ip6_test_run(uts, ip6_test_dad);

-- 
2.53.0

