Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3C3606A682
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ijoMhquv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRGAM/GK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29D7681110;
	Mon,  7 Dec 2026 18:15:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xA3k_9O9cuED; Mon,  7 Dec 2026 18:14:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3BFD28110B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667299;
	b=HCbf1+h3WzJMOpsnb8SVwTT0Gfiq0Fihhu6+Ad1h9AXUfXqwoPN+7yWykISOIZdGGG4R
	 Mu8O6oGyPGdn6vsrq2WVlxLRas2b12aC6A05hISMgGjI6R6p6UFEICoIIqCry497RKJ0w
	 i5SrzC/BURYQB9jB6Xu+TYq+S0p4jaqcfzZ/BbB+Ivy45j1vSa4JUNOkJeGoU4g43R7J6
	 j+O/vXWAjRs5MD3gUx70rhggKQ7FDqjfjKwYSid43nBro7ox7uiDwUBC0dcHFtWepXKbU
	 cR7bxV8HJoGVvhpN0IeI03TtaV4kwsug48dHiY13bICsMTo7fKEp2rBoajIlVa4gXYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=INJOaLbA6vmaRW7zGsOOeuoJyr2oStukCnz+BpyYeis=;
	b=MsfamvcIt+kOib5vjZw3Ip6KWUpW/vg2Old0PHv+Uvbl0RcJdwQ85EEQ2zcXIzEt8O37
	 LbPahuXhRqgxSPAG9efMMMEsBn6HT65d5xzh12fIZXYmVfc4YtzPFh5vD4Vz6aeTywzVu
	 8Al09CiYavHncslhALUZaCgEMxTELf346BYW116phT3djgQHrVJlasF2Zd328enT8vBYO
	 4nOF6uZJZO48gBpWh+ljv91vczQOdwM/M8QC1eyGAXv90Tqp829N8z/+72qzHPtQH35l1
	 kwQIt8FYlI2BLLgLpLpBPAX8tFA3r5A7cBe8lpcqS2eyNGO/nT4FXHD8RaJNe3kT2TQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zRGAM/GK";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667299;
	bh=INJOaLbA6vmaRW7zGsOOeuoJyr2oStukCnz+BpyYeis=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ijoMhquvapoFqBJMLOzyCk9IQserhEsoIHimGSnFkVqiIBgtBT1qwIVpJCt3wTduP
	 mb72hTIFcq86vVR/H0xGL7JjTiZTIWTmetwAIak18VKxaowe/kih5dRlDMJgm9xQgo
	 NxdNvkSAHb+0TZ6ZXYOIOwZ7ElN4ZEs2EN/kWnDx2a0H3Ow2yjN7qtXxcPCtK2Bcyt
	 Cm2dTMldIxN5fQi8uGTajiJvtUF64YIhe3psLZL8q6JOchfFhiuOCrQvdRZyZBgBDg
	 xRPb/Nne3COalJdTOd/sDg6ffRPcHRGUvrOMB7BFYnlVF3Sh8QPJhP58UGtT/dhxxy
	 U8FtjFVEjgGkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BFD28110B;
	Mon,  7 Dec 2026 18:14:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AF39B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8071980F80
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UP-h3S0wSQsZ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7FEA580DFA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zRGAM/GK
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FEA580DFA
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:49 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-8631e07b756so2040712a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667288; x=1797272088;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=INJOaLbA6vmaRW7zGsOOeuoJyr2oStukCnz+BpyYeis=;
 b=zRGAM/GKV1ftn5yvP5M5Ly1N6Muk4/B4vAnofdBeQJzkNdidy4QAaKoNSeY9sq/NAo
 qJd1UdWWG+ifXHsvZhmqzsu0U1KlIYtgACJryV8DednSuT6Ud/2owTHivpQjZ67UVU3T
 WeWR/36HppRYvxQTRUlIRvESmPV5DbME7oUVliQ1/2hXtduXziW5WsrzsOHQvCgAgCWI
 SrODGbPnxLfdLSXybvZDKFOLKZRgCcfJHzRiDNJAjhi1H8P4LrUpm9x3NvdOZ2MfLnBH
 N4mNX89TNuS3YhNMZog3Gr4kxOP8+bh0TIb/fydUy0OsKuyI95r9sUWqg6/HpHlaF42f
 UZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667288; x=1797272088;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=INJOaLbA6vmaRW7zGsOOeuoJyr2oStukCnz+BpyYeis=;
 b=Zdug+JeId9q/0jo3mH+QzOBDWsEohdTlaAh/0pvE8BddxnJzuZcb+8AL7LFkFkxnYo
 jaRpPqE5NqT9uNkeg4fqf9gJmvq5SvxXvsCYfnvKe05gTJQw5fAd2DuZUZRR2ipuZXvp
 9yIXoCpLbO/vf9kC5zsYp0iUPVw04Zd0DOVqgyCwue0+LQTNyJyWXen/RzWEeS0/iEeK
 xXT1BOSAg61QZY5K5jBeRPa87IyJt5XZNHpNc0syD+Dk4RPkE1ba7tfisvUSSAB34URs
 xtky5vG3Ry4iZUkp5//Rk2aQ8wM9MVMDr8R9yw5ekpAOOGj/CMXqtpBBViTlPRmExTJI
 UsUw==
X-Gm-Message-State: APuU4Z+RUDIToIXqF+7CRaLffHEbtYBGd0Hd4U73ZCMIZDdYPiP/dKJk
 CbRU4mLqdNGcoddqXdQR3EiZLhDUAx7bz/ClD9g0fSJ95kKiy2mf/XX7
X-Gm-Gg: AZFdTZcB2cTuEg/u7QQE18q/jtC/oPAOm1H82580H1LIKZdUWhrONRMGFhIbF55THw8
 BG7XwBAnTergKnCE+Rta28bcbwdyovUBYAqWxSD2YRj7camfTF4aYjW1T3e9JPYJUAUBuEZgfPw
 iNMl4Ih/axuz14ftztFkt0tJwBpya96le57zXhlvkkvMMAKtHRYSPeW3NsZoXLdQTv2uNvfRvGt
 IVud+y8Mjk1NTHVLcX+OA2kCvXlwHmeyphywiJt1oPA07DLDN1Yr7vY/YV0r7zqqfpYGupA/3Ba
 fT/tijha0D6Al6WA9UU47OAQ7pEX8GodHBvDcQ3+W8hUv3vU/FexCRjf5eOrCGd3KnSxRPv4WNR
 00+7qJ+bxTQsK9Ang1ON3YIxSCBdvzBSjooNFSebDummaad+9Is/I/szokEdabMe3EE+qGNxLwp
 RjCclGPTF3GN/dvvSfELtCxBg8eYjlNoAP32q2acdTZAIm5E6WWStvtbMWMbq7LLPzw0tdKOgRX
 RUxFkuK9avOp+K+CsUahIZVrHS1J52RGsRAPwQflbJmi469dVm9jk6tSxHNSmN3a3iCadOKI6Pf
 MhaVvlb1PSfc7+qdOfEQt6hS03KR99ueEQKbDujsqqw8cVJuEP/maoJLmLcmgkJcBZXNhJqC5qr
 vfyJQYU1wMCspKRzpxrCBpkkNKm1S15nP0CJOplTUZzOu7u5Dj2KxokC8qB+4pMKStQhHaNSDAT
 CGRyUQe7iOnJBTPta5Zrl7cDCwGqxmmGtAKtEKsMt0Q+CWvit7V8oqPGA=
X-Received: by 2002:a05:6830:6416:b0:846:7d51:d9d7 with SMTP id
 46e09a7af769-863f89e3d4bmr11203750a34.28.1796667288190; 
 Mon, 07 Dec 2026 10:14:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:14 -0700
Subject: [PATCH v4 08/11] net: lwip: let UDP senders avoid neighbor queues
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-8-32df5fe57584@gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
In-Reply-To: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UDP sender can stop its network interface after send reports
success, even when lwIP has only queued the packet for ARP or IPv6
neighbor discovery. The queued packet is then lost before reaching the
link.

Add a pbuf flag to return ERR_WOULDBLOCK instead of retaining
such packets. Carry it to a separately allocated UDP header pbuf;
leave normal neighbor queueing unchanged for other traffic.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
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

