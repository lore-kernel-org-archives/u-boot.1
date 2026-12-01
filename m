Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9D8606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NYkxX2+3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rf8WJByZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 941AC81EFE;
	Tue,  1 Dec 2026 21:33:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0L-BTtR3-iQD; Tue,  1 Dec 2026 21:33:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0FEB81F01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160821;
	b=oKiefoFQSYSeiTMswyqJjOmftyUy5UzxWSFl3netap+9LwGX8gTZg0dnvnj1nOn3IdYg
	 SL7xXiHPznMGLuqXzhdpkSIi1L3GXqg4F0ZEg6ggfe42gvov6RKq6E2Uwb4K5KteGf9zt
	 EWOO59W573Soi7SOA+3F8M5Rp99zoKndcEku01WyeN/UZg2LB3Sw5ps09/qc4qzE8INFC
	 BA1TtIe2xBHwyqkVlHGXeoILPqHWftkS2OR2aN5HVSzMcTRTAZY6pKG42KmvCY9xkwhf/
	 O1vEswPENw1Hu47r17+j+g1ksOYwynIUkd9cxOooj9NPwskJwC71ceW1U1zceb6mKoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=S3W8FiRDNEaN4fr6Suoo/LUDVoknEQIGxuMTRvxlm5s=;
	b=l0KRvD2nznlssEQPSBx7juRzI4UX0rlzvHULq7yLcf9kzJ0K8yTCvqnTNPgZpamNi4jN
	 HN1L20avhtCfXQ90wlhNiQq4DSa9K78bR+MNeNv4XMl+fPFYiBXTnGe5VpTWTVFvNvBnv
	 p8nY6p+oJhimgvqW1Du4J7LjZYjGTOuJmlUuNSCCo23VDRy4S8O1fo+2lNy9SyOAJO+ts
	 PYTYahamAOiP5T4Y9N3oZrcwPh/vVbb7x/ygE2b5eDV7mA3hhHQtLtmMPJeVIvfI+ENgp
	 MDIJ17fu+59EyUOrKWfvr9jgfuy1GS0dqGy1DqZeWAO4DPE2U+Qiy00cqRn02an/cnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160821;
	bh=S3W8FiRDNEaN4fr6Suoo/LUDVoknEQIGxuMTRvxlm5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NYkxX2+35gftgCCQFhiFxLQtXGhTWb1rhsZ2+IJoHaSLqwOUk2c/Klg2t2gUdcGII
	 YhRGa6CGEBAQSx1d5v7K1PcqPT0Crw74GzH/q0FoE8fO4QEmO7KuSWl84ic+KDdr8R
	 njoabaTQ+MaGYbqUME6ziMmmn31UhF4w9I26p8KkZNL0nD72xYBv67+diOBKFyrYyk
	 iO8A6uy/Zrue+9VsbEc5e5a8R/ME8zJsxg3D+l7TOUmrePJqeNbE2gCswGT3vso5sx
	 PL338qwDnqsrTTaPY2GnyuWb9dp3dgry8JSP6+U1j5LyCYRLMIEfq32vOfhr8nsAx4
	 Z53B/RuF2DJfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0FEB81F01;
	Tue,  1 Dec 2026 21:33:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 54A6F2E4
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 463C24038B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BFnmdVXNsLaA for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 635114016B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Rf8WJByZ
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 635114016B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:28 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-843cf077f10so16677416a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160808; x=1796765608;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S3W8FiRDNEaN4fr6Suoo/LUDVoknEQIGxuMTRvxlm5s=;
 b=Rf8WJByZ/ZJEB4AdjR50xOGfArtscYQ0ZxKfXsJI6MfTSW4SG/VCZ7seVfcsRZ4Hvt
 JyUYp53ZDxbUDe93qd4ReVHRnPM1xbwmvttEvAybdPu7oS94dVYW82uX0zUQKDvL2Y21
 eaJPLwACPB9OvX+j9AvlqHNQ64al6Nf2WbHiqW5oeXkE3HSF1VzLApf2A+MbbFQLEFT5
 xjgspkLsY2jj4rCKW3Z5qr6ajlG5/yV3kY3rDvt/iyFkqHpso3gHqxpVvfGkYcI4/pyU
 XGZSfO6Y28YgoLg91MXaTOPcXFuuT+uFJc+4EfdPJyqDZOo7273P6Nfb/u5rSbBI3cRq
 Lm0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160808; x=1796765608;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S3W8FiRDNEaN4fr6Suoo/LUDVoknEQIGxuMTRvxlm5s=;
 b=qO7LueEz19I97dwvJg5Asx0xf9BbkMu8kbcLBG6r26BTEFEW0l3Ec2EMHJMlvxusqA
 i21tD9RH5khcA0b1szpmyeABqEFzIkw04W1VTdePp1Nki6vuZU0xldYrD1DWVJSjBYOD
 JxYZ0VTCu1kqFcDObczrjhE6TUjCNH/YgJHv+qTYPgd6RdWaxWbEcSJ6DCf4vXUf5HHI
 zwLhD/olGeRJGn1e6ydIXfRMTvyaTzU6NXISSL9ucBZOvuYC27HXxIl3fIyhZ8QUvySL
 YNvgkWCwONYKfH64k8jL+4M409phKASZkXC/atX4S4o2tuSJv7M+OTFDx4bQXzHT4TH6
 NNbQ==
X-Gm-Message-State: APuU4Z84kQWOhfbSz6BuyODh6+Vt+ogFym9p4td2t3kedxP5c/xuxTgI
 DRtP9rpxDTh8/B6nLdOr69AfoKmGWB047s8/CxZyzxZuhKM6gBQz3+fpG8ZZzS8vTVj76Q==
X-Gm-Gg: AZFdTZfesH/EQRofBd/m9fq0s8D3I1W6wxqEZ4R6LxMcvpeUgDw8qS7tC5U0dzfjO/I
 VhAzbMETAamlG0YQ6R8w8mw7+0whZRBCrBE7PTWQSPbyvMFwv2TShbHvXwmzxjrxC/Fr+y7LENN
 Rint0vfxY1JNhJJIG6mqOa07Xc5tAR/+7Iy3JULoffjywVkI/HnNOfmYS3xT5PB0DrcQ+h7l5bI
 id57OMg2Paw75JGXfbQhrSB3sGFhmsOPP0Tiw6rRdcUbyMwSHiRKE0BH9+9VDRQL9SpCCQ56mwS
 PIaqIxbiEHQT/0JPHYRAFKNtdLD+DDt6bdom6gWkywd8+5kPRhVeauZOVoHyp6VnMHcJP10jhOP
 2hWxgNBaM4p8r7IiAu5ZcbKDDaja0ckY5Pk1excpXMT86Y2dQ1+133NpQCYQHP2OsbPg6aKpfbe
 spdu9y1cX2I4mA/HNlUR7RHls52dqRlPXfQ7DjLs2CeumH6YgG38mNSdU5WZ7HxThUN7ymDIhAx
 WbNMuA00jcohxZGI6hXi6vgCxTGXQSHYoAeibpDN7/kRHkRuQncvXWFcAnYH6XT8UrlqSokCMXy
 HoWFDAdj+msMunNV9eTNycGoM9TDMmnUm5IqydWbk1yxxPULDUtWGq6OrQ6AOmcFF+NR+9ZIBzP
 G02bf0mN8AVSumj60n9frE84zJTEP+589dL/eHbVWEwgW+piTzIUq6qvEnQH53hbYf0FcFZ06lR
 E/pRSk+/wdBGA64isnHyfA8Itu0LggZtVmm32wxR0SnkYHi5ybJ352Xw==
X-Received: by 2002:a05:6830:2705:b0:81c:37e2:2012 with SMTP id
 46e09a7af769-8631578692emr40465382a34.15.1796160807702; 
 Tue, 01 Dec 2026 13:33:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:49 -0700
Subject: [PATCH v3 08/11] net: lwip: let UDP senders avoid neighbor queues
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-8-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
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
index c3c4a6a558b..37e527ea243 100644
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
index c787ae0a510..6c21cf6a2fc 100644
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
index 7a48b33dac9..e65d560b68c 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -960,6 +960,80 @@ static int ip6_test_ping(struct unit_test_state *uts, struct ip6_test *test)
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
@@ -3245,6 +3319,12 @@ static int dm_test_lwip_ip6_ping(struct unit_test_state *uts)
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

