Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C49D606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YdBBwkTA;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=B8lqg0iQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 450E640C32;
	Mon, 14 Dec 2026 06:24:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iZD-Hyi-WbAP; Mon, 14 Dec 2026 06:24:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 84F7340BA2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229488;
	b=E+T8SfnLMdJs2pVZU9A4RRi8C4nXbRNbZSKNMPow3gxIguFfuQLKNNMAqt9vFsAcYn98
	 TQ/FZq4yahnN2gdNKAFUic/bsgwgxHJ32H+EkSYRsfwSAbSaUEd9YY+OMe1EFBi8tnvP/
	 kU81CUOsAa7KO+odDCYgb8c6s5AI7gdSdPf6eG1lMskPtfSzwl1f08Y15oy/D9BKAjLax
	 8acbmkUcTdzlbIZb9OMY238jjmlQILHbwa6QzJO+33Lyf+dByednGr0NK73kTWsrxduix
	 btDQU4e3mA1Pqb3ISeXLzUqsU2pIO4ZTedLcY8s7cJu2ZYsbxVHeYbNTG3TACjz2Hyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229488;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3evc4cbVNn/ugVTCeuj8dnXzvM43+vVLfWFqr5U9CkE=;
	b=iLl1qqAWRXI9AQ1HNRaPLExKQNMsS4vQRHWm+5JA4CSb86qgivSmZH7zoEmuz2owffts
	 fw0blD43iyw7yw0Rfiuilf/rK9dM7xMK/EWJdlNIiXOJFsBR+T/DGI2UIeke/lJazkvvR
	 OPz6pwIUap165ddx3aNVitWkTNdZwEQ8Bu92GNGFuzd36K+RIr8eDdlz/skyIOsUtiIyY
	 AQbPIVVg8GeZIXjgH/3Wx1APZ+VzntGojI6RI+RGMKyeX4ukBoS0f+kj2kUtRtq3dakla
	 o87MGD3kw1OallEELJQQ1qdaFYdgfvh2TMIpZsjEmksnGr7u6JumZHw6cbGmdES7YFw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=B8lqg0iQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229488;
	bh=3evc4cbVNn/ugVTCeuj8dnXzvM43+vVLfWFqr5U9CkE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YdBBwkTAbT4EV/qmBTUh8TJTr0UmTp1lreZyQAMDl4/7dLvA9wEQY6KOALrMPjOKm
	 BZoN5/KpE09zhJoB9rs8bRppUzGmFSIwOgK/SWsxnxjAwWL5o6E+0w4IZh9813HkhU
	 ureA8EaNPN8svpOlYHjDrK4shkap/1YAhisQOrtPb4EHMXsleage1uJKyhSPXiMjZA
	 rLXfiS3u+b54qNRwcxhEqVnk5KLuhgYnBZopHUd8hlb+dw7rucuei1iHrUpK+fKkyE
	 n1y9dmrkEQ/cBTEeuBryXxPAEq80OSHlD4cimM2Fh+sgQI6QijZh8MbnCOrpVOt0lD
	 4Mq3SBf2aFIYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84F7340BA2;
	Mon, 14 Dec 2026 06:24:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B4D98105
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6B6B40B8F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QA_XU8eLRxoK for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:24:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C531D40AAB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=B8lqg0iQ
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C531D40AAB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:41 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38431138772so4243982eec.1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797229480; x=1797834280;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3evc4cbVNn/ugVTCeuj8dnXzvM43+vVLfWFqr5U9CkE=;
 b=B8lqg0iQK2nF6gAfvMWgzB40wUmzIjpr/eGz8dz81WrDpbjTKTfdUbN4YeMmC+oQ3W
 /KcIuXPYBz3wuyznM/+af/Z+SR+1MyXM1aWuWSjwM/QXKgaS2QQCstuGoNk6all+fEIY
 wGj74ifXv6LEg2PpjGey3Xn8QP9ICvJB5AXIJE42H+y7XpTntpEetlenoZKTvv2NkCNO
 utEj4zUhMNNaS+YCS+5OG+BIFnBdiVeSUK08K+JnwlscCZv9SCbrpMaPa6YA5ktLsFZX
 Gi+1wZE7zJ+d2QG4E+JEu/liG+AOKHCU9ZHw0MDZv0I1akVMcBMQKYfY43cFun05hVuB
 +8cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229480; x=1797834280;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3evc4cbVNn/ugVTCeuj8dnXzvM43+vVLfWFqr5U9CkE=;
 b=c9CbZjS6/zKu2XPtlfiutTiAphS25/RpeA4MAZQ3wwnEpvr3wXjs+Q5oq7uWkqupMv
 xku/qtJCXlIzLqZcr26kSW61xwv6KcGJ3op3q8oau3imIkbcspWGgx7X81ql964l8MnQ
 ZNMKrmOuOT0kzEo7tYl6BFbZnuXSjzEFMgPXX/Cfc7Yb1/bI72GoVI0+mckyVj6Rrhhy
 EkU7ITWW7r0vHCUzMxRsmrPZbDD/9rPMGJFSylN+IRr95I1JKv7rrBWxleRWe6SHfndS
 4FYTqqEALtKaGVoDUB8Emx5fqDnira6YDupA7BuDiDzaFlMsu//6XYNWK3dkKsxb7Be8
 m4SA==
X-Gm-Message-State: AB4q+uGQ0Y/l/QtlIbkAV/WqQOzKFFqJfhNqoa3e68nB3Gf+uKP4aM2c
 48OuYE/SOZi0I0oxFdZtvDGvTBwytFoVRRSVSP2nDuCz0qF8Ua6fbqxN10amF3ukl9Y=
X-Gm-Gg: AZFdTZcvQKMbdrjXySroZQki1Fdob8EfS4+63oxWDcPcAtBNzolABzEI1J7bsbdHmlT
 czbPxvJR2D4Y3BnCPJdLInE1VWbDOuM+7JNg/DgEtg2Ei7wHQ+ss7m8JosamUHg9Lg4EBKyL8PF
 CqN6OWJhhh7XZgFnJ13SyMSqBc3dzHcwxdXi+60MKLFJ6tdaEFJqV/JeMzkwwB/52AlMCQWK99a
 BsMZGp93whv6oqLYK7/4LKARJAOMlLXun9EQJjbK3ZjtYrMgDL+D8eR5TcFhb/IeFqHQ7hHdrqn
 kQl71Ucw5pKiOnXvR+Ki0AN91Rk9fMl/yAoKIoVqmZ0ua+s4tkISuiEsRGoytO48iWNANVVRbr+
 JoZweLu3nr1PuWLfdBjbDpIMP76tJzAxnjebleLlyh8Ztmye3zCN+V0c+N49misAC/nxLTTlKSe
 zsXProZW7f0F6/P4JJdlDeIzOnr8kMFDoIQrpSbinQwaeDtjkLb6AVQFqMLuQqZa9ylxYZyZkMC
 LTQS6DCIckwKnvINp6iWwYVtuzEek6eu+qxLLNyXKo+MSx3lcn79Bj3x8oAIPY36i5B1S9H03R7
 ml9TwgbIlEABF2rdb0Ovx/ieJtenNohPqPEcX96gwm83mUpFOvZnUYUK8Cii2mNrajw98KYilWR
 e8Sm4ce93TQ==
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id
 5a478bee46e88-389f63fdf08mr8295560eec.27.1797229480361; 
 Sun, 13 Dec 2026 22:24:40 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7714a03sm26680154eec.25.2026.12.13.22.24.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:24:40 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sun, 13 Dec 2026 22:24:38 -0800
Subject: [PATCH next 3/4] net: lwip: let a client bound the waits made for it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-lwip-wget-timeouts-v1-3-d2703271de50@wkennington.com>
References: <20261213-lwip-wget-timeouts-v1-0-d2703271de50@wkennington.com>
In-Reply-To: <20261213-lwip-wget-timeouts-v1-0-d2703271de50@wkennington.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Igor Velkov <iav@iav.lv>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.14.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The helpers a client calls before it starts its own exchange each wait
on a timer of their own: up to 15 s for a name server, 10 s for a DNS
answer, and 15 s each for the link-local address and for an IPv6
address or route. A client that has to finish by a set time cannot cut
these short, so the time it is given can be overrun by tens of seconds.

Add an optional time limit to struct net_lwip_ctx. When a client sets
it, net_lwip_ip6_start(), net_lwip_ip6_prepare(), net_lwip_dns_init()
and net_lwip_dns_lookup() stop waiting and return -ETIMEDOUT once it
runs out. A zero-initialized context has no limit, so existing clients
behave as before.

Add a sandbox test with a name server that never answers.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 include/net-lwip.h  | 18 ++++++++++++++++++
 net/lwip/dns.c      |  4 +++-
 net/lwip/net-lwip.c |  9 +++++++--
 test/dm/lwip_ipv6.c | 39 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/include/net-lwip.h b/include/net-lwip.h
index 5d183e4b556..80a04be4b17 100644
--- a/include/net-lwip.h
+++ b/include/net-lwip.h
@@ -29,16 +29,26 @@ enum net_lwip_addr_mode {
  * @dev: Ethernet device used by the runtime
  * @netif: Shared lwIP network interface
  * @addr_mode: Address mode requested by this client
+ * @limit_start: get_timer() value that @limit_ms counts from
+ * @limit_ms: Optional time limit in milliseconds for the waits made on behalf
+ *	of this client, 0 for none
  *
  * Clients must zero-initialize this structure before passing it to
  * net_lwip_start(). Multiple active clients share @dev and @netif. A client
  * must remove its callbacks and protocol control blocks before calling
  * net_lwip_stop().
+ *
+ * A client that has to finish by a set time can fill in @limit_start and
+ * @limit_ms. The helpers that wait for an address, a route, a name server or
+ * a DNS answer then return -ETIMEDOUT once the limit runs out, instead of
+ * waiting for their own timeout.
  */
 struct net_lwip_ctx {
 	struct udevice *dev;
 	struct netif *netif;
 	enum net_lwip_addr_mode addr_mode;
+	ulong limit_start;
+	ulong limit_ms;
 };
 
 /* HTTPS authentication mode */
@@ -82,6 +92,14 @@ void net_lwip_stop(struct net_lwip_ctx *ctx);
 int net_lwip_restart(struct net_lwip_ctx *ctx);
 int net_lwip_refresh(struct net_lwip_ctx *ctx);
 int net_lwip_poll(void);
+
+/**
+ * net_lwip_expired() - Check the optional time limit of a client
+ * @ctx: Client attachment
+ *
+ * Return: true if @ctx has a time limit and it has run out
+ */
+bool net_lwip_expired(const struct net_lwip_ctx *ctx);
 bool net_lwip_parse_ip(const char *text, ip_addr_t *addr);
 int net_lwip_resolve(struct net_lwip_ctx *ctx, const char *name,
 		     ip_addr_t *addr, u8 type);
diff --git a/net/lwip/dns.c b/net/lwip/dns.c
index df542e312ea..8915d14955d 100644
--- a/net/lwip/dns.c
+++ b/net/lwip/dns.c
@@ -139,6 +139,8 @@ int net_lwip_dns_init(struct net_lwip_ctx *net)
 		}
 		if (ctrlc())
 			return -EINTR;
+		if (net_lwip_expired(net))
+			return -ETIMEDOUT;
 		ret = net_lwip_poll();
 		if (ret < 0)
 			return ret;
@@ -173,7 +175,7 @@ int net_lwip_dns_lookup(struct net_lwip_ctx *net, const char *name,
 
 	start = get_timer(0);
 	ret = -ETIMEDOUT;
-	while (get_timer(start) < DNS_TIMEOUT_MS) {
+	while (get_timer(start) < DNS_TIMEOUT_MS && !net_lwip_expired(net)) {
 		ret = net_lwip_poll();
 		if (ret < 0 || result.done)
 			break;
diff --git a/net/lwip/net-lwip.c b/net/lwip/net-lwip.c
index 3ca2e0ee0ef..3338f6e616a 100644
--- a/net/lwip/net-lwip.c
+++ b/net/lwip/net-lwip.c
@@ -787,7 +787,7 @@ int net_lwip_ip6_start(struct net_lwip_ctx *ctx)
 			return -EADDRINUSE;
 		if (ctrlc())
 			return -EINTR;
-		if (get_timer(start) >= 15000)
+		if (get_timer(start) >= 15000 || net_lwip_expired(ctx))
 			return -ETIMEDOUT;
 		ret = net_lwip_poll();
 		if (ret < 0)
@@ -861,7 +861,7 @@ int net_lwip_ip6_prepare(struct net_lwip_ctx *ctx, ip_addr_t *dest)
 		ret = net_lwip_poll();
 		if (ret < 0)
 			return ret;
-	} while (get_timer(start) < 15000);
+	} while (get_timer(start) < 15000 && !net_lwip_expired(ctx));
 
 	puts("Timed out waiting for an IPv6 address or route\n");
 	return -ETIMEDOUT;
@@ -1258,6 +1258,11 @@ release:
 	return len;
 }
 
+bool net_lwip_expired(const struct net_lwip_ctx *ctx)
+{
+	return ctx->limit_ms && get_timer(ctx->limit_start) >= ctx->limit_ms;
+}
+
 /**
  * net_lwip_poll - Service the shared lwIP runtime
  *
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index 3981ff2a086..b008de027cb 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -60,6 +60,7 @@ struct ip6_test {
 	unsigned int dns_queries;
 	unsigned int dns4_queries;
 	bool drop_dns;
+	bool dns_silent;
 	ip6_addr_t last_dns;
 	unsigned int dhcp_solicits;
 	unsigned int dhcp_requests;
@@ -392,6 +393,11 @@ static int ip6_test_dns_reply(struct udevice *dev, struct ip6_hdr *ip)
 		timer_test_add_offset(11000);
 		return 0;
 	}
+	/* Unlike drop_dns, leave the clock alone so the caller has to give up. */
+	if (test->dns_silent) {
+		test->dns_queries++;
+		return 0;
+	}
 	ip6_addr_copy_from_packed(test->last_dns, ip->dest);
 	len = ip6_test_dns_answer(test, query, IP6H_PLEN(ip) - UDP_HLEN,
 				  reply, sizeof(reply));
@@ -3360,3 +3366,36 @@ static int dm_test_lwip_ip6_wget_timeout(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_lwip_ip6_wget_timeout, UTF_SCAN_FDT);
 #endif
+
+static int ip6_test_limit(struct unit_test_state *uts, struct ip6_test *test)
+{
+	ip_addr_t addr;
+	ulong start;
+
+	if (!CONFIG_IS_ENABLED(DNS))
+		return -EAGAIN;
+
+	ut_assertok(env_set("ipaddr", NULL));
+	ut_assertok(env_set("dnsip6", "fe80::2"));
+	test->dns_silent = true;
+	ut_assertok(net_lwip_start(&test->net, NET_LWIP_ADDR_ENV_STRICT));
+	ut_assertok(net_lwip_ip6_start(&test->net));
+
+	/* A client's time limit ends a lookup that would wait 10 s for an answer. */
+	start = get_timer(0);
+	test->net.limit_start = start;
+	test->net.limit_ms = 500;
+	ut_asserteq(-ETIMEDOUT, net_lwip_resolve(&test->net, "slow.test", &addr,
+						 IPADDR_TYPE_ANY));
+	ut_assert(test->dns_queries);
+	ut_assert(net_lwip_expired(&test->net));
+	ut_assert(get_timer(start) < 5000);
+	net_lwip_stop(&test->net);
+	return 0;
+}
+
+static int dm_test_lwip_ip6_limit(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_limit);
+}
+DM_TEST(dm_test_lwip_ip6_limit, UTF_SCAN_FDT);

-- 
2.56.1.987.g2ec0ab4260-goog

