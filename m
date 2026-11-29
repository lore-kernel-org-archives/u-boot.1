Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19785606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rh1+EurA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikwahccu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EBF9380DC1;
	Sun, 29 Nov 2026 06:55:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BbldgQX30o9I; Sun, 29 Nov 2026 06:55:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C497B80DBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935304;
	b=dp+WCgCtwqsm4uFKSFF38oSPWDXbW62A9x9phaNe5K7tdH3Ewsnf3L2TgxfTNoIAaLIC
	 x5FB27Nde/9DKPyn1qUUJMs2ZXbysVWdC5So164Y1kgzC7H/P7mA4b7XHE20/mH4pJQ5Y
	 DA0QWSHMefrNBXrlUQ3i+fhlDfsJ7BdIhEWajFQYcdiUms9R3omnb47htom4JszSKEeK6
	 KE8HgSbNdgBN0TDVAyq+fr/YYFtNpFYjTMO0FKbJs7ADO1zw6afz5yljdxU5z6BiIwO0f
	 L2OI+YADSWg/RpPivOFd5RlUj8jXwvrDB5Ubz0x/S6/kPykDpi+8XwGSRH3yqacYMiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=wTD6wFMA56pUN9rTn7ERhdrF/wajH/gcK7G/8WFF1uQ=;
	b=kvUXnJRB5+q9Ekiw9hN20MOcg6wZqllaJFxbha47fL4Geaw341zvJ8AuFRPZolEecLdV
	 WB1bunQdzrSO+onaCNJSu9qesys8Qx1K30ZbCVSRvcO+NiwGze6DtYzPOYzXUb3hiDgyM
	 CXPDYN4J0Dgm+1xkpE7mCd9cVJaKXYpwr4idBYBLcT1BoREZczydr86iSvfAgRdL6vaWQ
	 c68rNlna6G+Qx0O54bZSZvWJlcw4nc/v4RP54XwXwSCuWTTxB0dohHmuel5JghiCQaLEQ
	 DXFtiReP3hPhppB0vUWGbi/3JOw/PwX9/AURs76tiX4hz7Gq/5dJs0wlKh5ogMr31xQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935303;
	bh=wTD6wFMA56pUN9rTn7ERhdrF/wajH/gcK7G/8WFF1uQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rh1+EurApLzObAEV81ipRs5lCdnLVhiy6WtWrux1y4+uHTOc8sGJjgwK4PLAq7rZl
	 S2n7Z0+z0b2o+VcFfLpSQLyJ9M+cOiRR22ZZ8yDRkVIjYbFWWMybMW/uR+8XzXtI/c
	 RpIVq1ls/f6joYHLHxbYYbxIHCjxP+TCInYo2orEa3ur/WSNx5iTpZq9KHI0xg7CmZ
	 NhUf6SLbbr7TH6eEQ31Y3n8ki8O/hsWH7vcEkei4I19zeXZJuKI+62WZPKQkI9XtM3
	 K7bmes+WgX6A5L5q0aOd18rEIKFuUrEC6QZ12XtYdfT1wUDqXGtbS/cx0gb2vdjyC1
	 iZiaytGKlzsWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C497B80DBD;
	Sun, 29 Nov 2026 06:55:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BD593C0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2DF03400BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hu4vf8g59qTN for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E6614400CD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ikwahccu
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6614400CD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:53 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-4b28d7c729fso7195629b6e.0
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935292; x=1796540092;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wTD6wFMA56pUN9rTn7ERhdrF/wajH/gcK7G/8WFF1uQ=;
 b=ikwahccuEykNrC2SpYCLU5UHlqiDUcrUbZpk2+BtO07vlMnFvm9uMQhxB0t9Mr7SKJ
 9tGJPoueUuZnamoOgroZJrwiilrM/QoepzASxU/ek4Ei75e0RzcNepzXp65DJdcdozgi
 7YMzt889KotIpil6vdb9CBgDMF7TtLv4dkiMDcC2cd67PafNgiL/Mwi2BGbrAD1daFpD
 cTm9OkwRvvK8ETS9hhoJASU60bFHC6k6Tk0qlGNu/RC8cWT7bqdHk5cTtzl1frTu2pCa
 aM4oFtwus7c7ANIlzs5VC6ijLZ6j+XmtOX90ns/V/tesbhfbpIUFRbUzAekWidH9VpWf
 ED0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935292; x=1796540092;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wTD6wFMA56pUN9rTn7ERhdrF/wajH/gcK7G/8WFF1uQ=;
 b=2TJmxK2I5UG5VCfieJOMi/Gaw70qC49rxfqTS/L8ExOfDYvttHoJIDWdYFmFZmU1XO
 t/HqmPC41HMhrfzKcwpH66geH65OgJ/PaGOa0KIlqx4rJz8+mGFbuFQ0cnQXNptrW4rI
 ZKJHdwuuIcjGSUiwlTHvg5VKUkF2HpAOcoj9mcFOKbN6t3FjhWYj9Vmz7XX2eDGPYPpp
 pT6uy4jMam71d1Sb8MaAB5QzONEpCdRbARI2RssgjR6Ubfqf23pYljIAK34qCNU+Qv0D
 mlqNOJ+Cm1YybpUrcAHJHoSaCxkR59BYx41YmlS/WAPem+TBqLOU3e8CaxfrWnEuxNYI
 cWGg==
X-Gm-Message-State: APuU4Z/cPI8LKiaSQdQvwOLpGXNlF6AIUVNCJnchobcqPyBooiP++oVT
 rT/Q2zo8pu3B5hLK5a4vJS2Fy17gEFva8S5qykrQn/nAdVv0W/v9qKDn
X-Gm-Gg: AZFdTZfYXXUdzvLTP6UYZHSli18eJDQfM1qlhYBkqGA6nIkpUZ0XRctDUQHlVP+vKMF
 ZC+jX4LNbgZXta/g9OVUuijBiEARkZdDLxyu7BZ+bSnmRPfsx+HpKNSzD6typGhYTQh7QyRdxpA
 7Bxws+OHOJoLW1AJBu5kNM+un/OVijfxCmEt+joj59uKe6ESJmmUM4btHfy82ciLvM6dqvhxsoB
 ztMKxa93mFTQgjMdb0z/M0xxhwn+hXw/3ZgeBzHK9jVWfQaHViTGJpxGUWk+Xek0TTMfw+HGC5P
 Fcele5QlQluF8Lx4AsxVq9w/Tjp/Km2QCLi+JtMnojL1OFUdlgooU3KsfeUmg7roZ86c1IREL3P
 wDnz1cYiow3gvwPRLxjYKi081BOUeeyiPUAuwJzoGF/3xXK2oDnL1hPWYoiOpsuGvvIRb27Ohmc
 FVcYavL1NyaN6T/l+mlkcI5wt8iGbyJcGubezaE0WZtHOl+a9yK/G68Nu82FVePeBHRZtRZE9mn
 d5ZRSq27vsy8g8zES3atIgIzxGe6BkBFJmL27Y/3m6sWdS0L5/L0Weldv/WvNfDvWv77kl1SRAm
 k9GxkNQRh7QnzOZr1O8zlVt78Q05DAGaQFB/y1/YnSK2xclXRihN/tCPVxEFCksf25S1NYGsHiQ
 cVzl7EWoRPC5tdT+XKTxDtuK+uZgA7K1fYxjhzMP639WLyMW7q8k3tW0Z6w2WhxFwCXzuCC4aAZ
 tVkO5Q8nW1cTybOzX3Xiza5+ja2/9d1AStpziXvYyQYqHIJAaaWtnDJAo=
X-Received: by 2002:a05:6808:199b:b0:4f4:9314:af39 with SMTP id
 5614622812f47-57a0900864bmr32859363b6e.28.1795935292403; 
 Sat, 28 Nov 2026 22:54:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:38 -0700
Subject: [PATCH v2 07/11] test: dm: exercise Fastboot UDP sequencing and
 retries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-7-2cac7858b38f@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check negotiated packet sizes, duplicate reads, Query between retries,
and a failed final reply. Exercise fragmented downloads and replacement
sessions, including a new Init while the original client is getting
progress replies.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS            |   1 +
 test/dm/Makefile       |   1 +
 test/dm/fastboot_udp.c | 388 +++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 390 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 40cb39dfce0..b28117bb433 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1052,6 +1052,7 @@ F:	net/fastboot-udp-common.c
 F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
 F:	test/dm/fastboot.c
+F:	test/dm/fastboot_udp.c
 
 FPGA
 M:	Michal Simek <michal.simek@amd.com>
diff --git a/test/dm/Makefile b/test/dm/Makefile
index cba32cc3dd3..56d917860d2 100644
--- a/test/dm/Makefile
+++ b/test/dm/Makefile
@@ -81,6 +81,7 @@ obj-$(CONFIG_EXTCON) += extcon.o
 ifneq ($(CONFIG_EFI_PARTITION),)
 obj-$(CONFIG_FASTBOOT_FLASH_MMC) += fastboot.o
 endif
+obj-$(CONFIG_UDP_FUNCTION_FASTBOOT) += fastboot_udp.o
 obj-$(CONFIG_FIRMWARE) += firmware.o
 obj-$(CONFIG_DM_FPGA) += fpga.o
 obj-$(CONFIG_FWU_MDATA_GPT_BLK) += fwu_mdata.o
diff --git a/test/dm/fastboot_udp.c b/test/dm/fastboot_udp.c
new file mode 100644
index 00000000000..c321755f8a3
--- /dev/null
+++ b/test/dm/fastboot_udp.c
@@ -0,0 +1,388 @@
+// SPDX-License-Identifier: GPL-2.0+
+/* Copyright 2026 James Hilliard <james.hilliard1@gmail.com> */
+
+#include <dm.h>
+#include <fastboot.h>
+#include <linux/bitops.h>
+#include <asm/unaligned.h>
+#include <dm/test.h>
+#include <net/fastboot_udp.h>
+#include <test/ut.h>
+
+enum fastboot_udp_id {
+	FASTBOOT_UDP_ID_ERROR = 0,
+	FASTBOOT_UDP_ID_QUERY = 1,
+	FASTBOOT_UDP_ID_INIT,
+	FASTBOOT_UDP_ID_FASTBOOT,
+};
+
+struct test_peer {
+	u8 response[FASTBOOT_UDP_HEADER_SIZE + FASTBOOT_RESPONSE_LEN];
+	unsigned int len, sends;
+	bool refuse;
+};
+
+struct test_server {
+	struct test_peer a, b, c;
+	struct test_peer *client;
+};
+
+static bool test_output(void *dest, const u8 *packet, unsigned int len)
+{
+	struct test_peer *peer = *(struct test_peer **)dest;
+
+	if (peer->refuse || len > sizeof(peer->response))
+		return false;
+	memcpy(peer->response, packet, len);
+	peer->len = len;
+	peer->sends++;
+	return true;
+}
+
+static bool request(struct test_server *s, struct test_peer *from, u8 id, u8 flags,
+		    u16 seq, const void *data, unsigned int len)
+{
+	u8 packet[FASTBOOT_UDP_PACKET_SIZE];
+
+	if (FASTBOOT_UDP_HEADER_SIZE + len > sizeof(packet))
+		return false;
+	packet[0] = id;
+	packet[1] = flags;
+	put_unaligned_be16(seq, packet + 2);
+	if (len)
+		memcpy(packet + FASTBOOT_UDP_HEADER_SIZE, data, len);
+	if (!fastboot_udp_input(packet, FASTBOOT_UDP_HEADER_SIZE + len, &from, s->client == from))
+		return false;
+	s->client = from;
+	return true;
+}
+
+static bool init_peer(struct test_server *s, struct test_peer *from, u16 seq)
+{
+	const u8 init[] = { 0, 1, 4, 0 };
+
+	return request(s, from, FASTBOOT_UDP_ID_INIT, 0, seq, init, sizeof(init));
+}
+
+static void read_reply(struct test_server *s, struct test_peer *from, u16 seq)
+{
+	request(s, from, FASTBOOT_UDP_ID_FASTBOOT, 0, seq, NULL, 0);
+}
+
+static int dm_test_fastboot_udp_protocol(struct unit_test_state *uts)
+{
+	struct test_server s = {};
+	struct test_peer *a = &s.a, *b = &s.b;
+	u8 cached[sizeof(a->response)];
+	unsigned int cached_len, sends;
+
+	fastboot_init(NULL, 0);
+	fastboot_udp_init(&s.client, test_output, NULL);
+
+	request(&s, a, FASTBOOT_UDP_ID_QUERY, 0, 0, NULL, 0);
+	ut_asserteq(1, a->sends);
+	ut_asserteq(FASTBOOT_UDP_ID_QUERY, a->response[0]);
+	ut_asserteq(0, get_unaligned_be16(a->response + 2));
+	ut_asserteq(1, get_unaligned_be16(a->response + 4));
+
+	ut_assert(init_peer(&s, a, 1));
+	ut_asserteq(2, a->sends);
+	ut_asserteq(FASTBOOT_UDP_ID_INIT, a->response[0]);
+	ut_asserteq(1, get_unaligned_be16(a->response + 2));
+	ut_asserteq(1, get_unaligned_be16(a->response + 4));
+	ut_asserteq(FASTBOOT_UDP_PACKET_SIZE, get_unaligned_be16(a->response + 6));
+	cached_len = a->len;
+	memcpy(cached, a->response, cached_len);
+
+	/* An unknown request gets an Error without replacing the cached Init. */
+	request(&s, &s.c, 0xff, 0, 0x2345, NULL, 0);
+	ut_asserteq(1, s.c.sends);
+	ut_asserteq(FASTBOOT_UDP_ID_ERROR, s.c.response[0]);
+	ut_asserteq(0x2345, get_unaligned_be16(s.c.response + 2));
+	ut_assert(s.c.len > FASTBOOT_UDP_HEADER_SIZE);
+
+	/* Discovery by another client must not take the session or its cache. */
+	request(&s, b, FASTBOOT_UDP_ID_QUERY, 0, 0x1234, NULL, 0);
+	ut_asserteq(1, b->sends);
+	ut_asserteq(2, get_unaligned_be16(b->response + 4));
+	ut_assert(!init_peer(&s, a, 1));
+	ut_asserteq(cached_len, a->len);
+	ut_asserteq_mem(cached, a->response, cached_len);
+	read_reply(&s, b, 2);
+	ut_asserteq(1, b->sends);
+
+	sends = a->sends;
+	read_reply(&s, a, 3);
+	ut_asserteq(sends, a->sends);
+
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, BIT(0), 2, "getvar:", 7);
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 3, "version", 7);
+	sends = a->sends;
+	read_reply(&s, a, 4);
+	ut_asserteq(sends, a->sends);
+	request(&s, b, FASTBOOT_UDP_ID_QUERY, 0, 0, NULL, 0);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_asserteq(sends + 1, a->sends);
+	ut_asserteq(2, b->sends);
+	ut_asserteq(FASTBOOT_UDP_ID_FASTBOOT, a->response[0]);
+	ut_asserteq_mem("OKAY0.4", a->response + FASTBOOT_UDP_HEADER_SIZE, 7);
+
+	/* Each read advances getvar:all once, even if an INFO is retried. */
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 5, "getvar:all", 10);
+	read_reply(&s, a, 6);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_asserteq_mem("INFO", a->response + FASTBOOT_UDP_HEADER_SIZE, 4);
+	cached_len = a->len;
+	memcpy(cached, a->response, cached_len);
+	read_reply(&s, a, 6);
+	ut_asserteq(cached_len, a->len);
+	ut_asserteq_mem(cached, a->response, cached_len);
+	read_reply(&s, a, 7);
+	ut_asserteq_mem("INFO", a->response + FASTBOOT_UDP_HEADER_SIZE, 4);
+	ut_assert(a->len != cached_len ||
+		  memcmp(cached + FASTBOOT_UDP_HEADER_SIZE, a->response + FASTBOOT_UDP_HEADER_SIZE,
+			 cached_len - FASTBOOT_UDP_HEADER_SIZE));
+	return 0;
+}
+DM_TEST(dm_test_fastboot_udp_protocol, UTF_SCAN_FDT);
+
+static int dm_test_fastboot_udp_write_fail(struct unit_test_state *uts)
+{
+	struct test_server s = {};
+	struct test_peer *a = &s.a;
+	static const char fail[] = "FAILFastboot command too long";
+	char command[FASTBOOT_COMMAND_LEN];
+	unsigned int sends;
+
+	memset(command, 'x', sizeof(command));
+	memcpy(command, "getvar:", 7);
+	fastboot_init(NULL, 0);
+	fastboot_udp_init(&s.client, test_output, NULL);
+	ut_assert(init_peer(&s, a, 1));
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 2, command,
+		sizeof(command));
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE, a->len);
+
+	read_reply(&s, a, 3);
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE + sizeof(fail) - 1, a->len);
+	ut_asserteq_mem(fail, a->response + FASTBOOT_UDP_HEADER_SIZE,
+			sizeof(fail) - 1);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+
+	/* Even a rejected write needs an empty ACK for each fragment. */
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, BIT(0), 4, command, sizeof(command));
+	ut_asserteq(4, get_unaligned_be16(a->response + 2));
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE, a->len);
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, BIT(0), 5, "a", 1);
+	ut_asserteq(5, get_unaligned_be16(a->response + 2));
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE, a->len);
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 6, "b", 1);
+	ut_asserteq(6, get_unaligned_be16(a->response + 2));
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE, a->len);
+	sends = a->sends;
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 6, "b", 1);
+	ut_asserteq(sends + 1, a->sends);
+	ut_asserteq(6, get_unaligned_be16(a->response + 2));
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE, a->len);
+	read_reply(&s, a, 7);
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE + sizeof(fail) - 1, a->len);
+	ut_asserteq_mem(fail, a->response + FASTBOOT_UDP_HEADER_SIZE, sizeof(fail) - 1);
+
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 8, "getvar:version", 14);
+	read_reply(&s, a, 9);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_asserteq_mem("OKAY0.4", a->response + FASTBOOT_UDP_HEADER_SIZE, 7);
+
+	return 0;
+}
+
+DM_TEST(dm_test_fastboot_udp_write_fail, UTF_SCAN_FDT);
+
+static int dm_test_fastboot_udp_retry(struct unit_test_state *uts)
+{
+	struct test_server s = {};
+	struct test_peer *a = &s.a, *b = &s.b;
+	const u8 okay[] = { FASTBOOT_UDP_ID_FASTBOOT, 0, 0, 3, 'O', 'K', 'A', 'Y' };
+
+	fastboot_init(NULL, 0);
+	fastboot_udp_init(&s.client, test_output, NULL);
+	ut_assert(init_peer(&s, a, 1));
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 2, "continue", 8);
+	a->refuse = true;
+	read_reply(&s, a, 3);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	read_reply(&s, a, 3);
+	ut_asserteq(2, a->sends);
+
+	a->refuse = false;
+	request(&s, b, FASTBOOT_UDP_ID_QUERY, 0, 0, NULL, 0);
+	ut_asserteq(4, get_unaligned_be16(b->response + 4));
+	read_reply(&s, b, 3);
+	ut_asserteq(1, b->sends);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	read_reply(&s, a, 3);
+	ut_asserteq(FASTBOOT_COMMAND_CONTINUE, fastboot_udp_run_pending());
+	ut_asserteq(sizeof(okay), a->len);
+	ut_asserteq_mem(okay, a->response, sizeof(okay));
+	read_reply(&s, a, 3);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_asserteq_mem(okay, a->response, sizeof(okay));
+
+	/* A new Init abandons both undelivered actions and unexecuted commands. */
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 4, "continue", 8);
+	a->refuse = true;
+	read_reply(&s, a, 5);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_assert(init_peer(&s, b, 6));
+	a->refuse = false;
+	read_reply(&s, a, 5);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	request(&s, b, FASTBOOT_UDP_ID_FASTBOOT, 0, 7, "continue", 8);
+	read_reply(&s, b, 8);
+	ut_assert(init_peer(&s, a, 8));
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_asserteq(FASTBOOT_UDP_ID_INIT, a->response[0]);
+	return 0;
+}
+DM_TEST(dm_test_fastboot_udp_retry, UTF_SCAN_FDT);
+
+static int dm_test_fastboot_udp_download_restart(struct unit_test_state *uts)
+{
+	struct test_server s = {};
+	struct test_peer *a = &s.a, *b = &s.b, *c = &s.c;
+	char response[FASTBOOT_RESPONSE_LEN];
+	u8 image[4];
+	u16 seq;
+	char boot[] = "boot";
+
+	fastboot_init(image, sizeof(image));
+	fastboot_udp_init(&s.client, test_output, NULL);
+	ut_assert(init_peer(&s, a, 1));
+
+	/* A completed image survives a transport reconnect. */
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 2,
+		"download:00000004", 17);
+	read_reply(&s, a, 3);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_asserteq_mem("DATA00000004", a->response + FASTBOOT_UDP_HEADER_SIZE, 12);
+	request(&s, a, FASTBOOT_UDP_ID_FASTBOOT, 0, 4, "data", 4);
+	read_reply(&s, a, 5);
+	ut_asserteq_mem("OKAY", a->response + FASTBOOT_UDP_HEADER_SIZE, 4);
+	ut_asserteq_mem("data", image, sizeof(image));
+	ut_assert(init_peer(&s, b, 6));
+	ut_asserteq(FASTBOOT_COMMAND_BOOT,
+		    fastboot_handle_command(boot, response));
+	ut_asserteq_str("OKAY", response);
+
+	/* Accepting a replacement invalidates the old image immediately. */
+	request(&s, b, FASTBOOT_UDP_ID_FASTBOOT, 0, 7,
+		"download:00000004", 17);
+	read_reply(&s, b, 8);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	request(&s, b, FASTBOOT_UDP_ID_FASTBOOT, 0, 9, "xy", 2);
+	ut_asserteq(2, fastboot_data_remaining());
+
+	/* A new client can abandon the partial transfer using the next sequence. */
+	request(&s, c, FASTBOOT_UDP_ID_QUERY, 0, 0, NULL, 0);
+	seq = get_unaligned_be16(c->response + FASTBOOT_UDP_HEADER_SIZE);
+	ut_assert(init_peer(&s, c, seq));
+	ut_asserteq(0, fastboot_data_remaining());
+	ut_asserteq(FASTBOOT_COMMAND_BOOT,
+		    fastboot_handle_command(boot, response));
+	ut_asserteq_str("FAILNo image downloaded", response);
+
+	/* A rejected data packet also terminates and clears the transfer. */
+	request(&s, c, FASTBOOT_UDP_ID_FASTBOOT, 0, seq + 1,
+		"download:00000004", 17);
+	read_reply(&s, c, seq + 2);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	request(&s, c, FASTBOOT_UDP_ID_FASTBOOT, 0, seq + 3, "12345", 5);
+	ut_asserteq(FASTBOOT_UDP_HEADER_SIZE, c->len);
+	read_reply(&s, c, seq + 4);
+	ut_asserteq_mem("FAIL", c->response + FASTBOOT_UDP_HEADER_SIZE, 4);
+	ut_asserteq(0, fastboot_data_remaining());
+	ut_asserteq(FASTBOOT_COMMAND_BOOT,
+		    fastboot_handle_command(boot, response));
+	ut_asserteq_str("FAILNo image downloaded", response);
+
+	fastboot_init(NULL, 0);
+	return 0;
+}
+
+DM_TEST(dm_test_fastboot_udp_download_restart, UTF_SCAN_FDT);
+
+#if CONFIG_IS_ENABLED(SANDBOX) && CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC)
+static struct test_server *active;
+static bool polled, restart;
+
+static void poll_during_erase(void)
+{
+	struct test_server *s = active;
+	u16 seq;
+
+	if (polled)
+		return;
+	polled = true;
+	request(s, &s->b, FASTBOOT_UDP_ID_QUERY, 0, 0, NULL, 0);
+	seq = get_unaligned_be16(s->b.response + FASTBOOT_UDP_HEADER_SIZE);
+	init_peer(s, &s->b, restart ? seq : seq + 1);
+	read_reply(s, &s->a, seq);
+}
+
+static int check_progress(struct unit_test_state *uts, bool replace)
+{
+	struct test_server s = {};
+	int action;
+	u16 seq;
+
+	fastboot_init(NULL, 0);
+	fastboot_udp_init(&s.client, test_output, poll_during_erase);
+	ut_assert(init_peer(&s, &s.a, 1));
+	request(&s, &s.a, FASTBOOT_UDP_ID_FASTBOOT, 0, 2, "erase:0:0", 9);
+	read_reply(&s, &s.a, 3);
+	polled = false;
+	restart = replace;
+	active = &s;
+	action = fastboot_udp_run_pending();
+	active = NULL;
+
+	ut_assert(polled);
+	ut_asserteq(-1, action);
+	ut_asserteq(1, s.b.sends); /* Query, but no acknowledgment of Init. */
+	ut_asserteq(FASTBOOT_UDP_ID_QUERY, s.b.response[0]);
+	ut_asserteq_mem("INFOerasing", s.a.response + FASTBOOT_UDP_HEADER_SIZE, 11);
+	seq = get_unaligned_be16(s.b.response + FASTBOOT_UDP_HEADER_SIZE);
+	if (!replace) {
+		ut_asserteq(seq, get_unaligned_be16(s.a.response + 2));
+		read_reply(&s, &s.a, seq + 1);
+		ut_asserteq_mem("OKAY", s.a.response + FASTBOOT_UDP_HEADER_SIZE, 4);
+		return 0;
+	}
+
+	/* The old peer's progress and final reads cannot consume the Init sequence. */
+	read_reply(&s, &s.a, seq);
+	ut_asserteq(3, s.a.sends);
+	ut_assert(init_peer(&s, &s.b, seq));
+	request(&s, &s.b, FASTBOOT_UDP_ID_FASTBOOT, 0, seq + 1, "getvar:version", 14);
+	read_reply(&s, &s.b, seq + 2);
+	ut_asserteq(-1, fastboot_udp_run_pending());
+	ut_asserteq_mem("OKAY0.4", s.b.response + FASTBOOT_UDP_HEADER_SIZE, 7);
+	return 0;
+}
+
+static int dm_test_fastboot_udp_progress(struct unit_test_state *uts)
+{
+	struct udevice *dev;
+
+	/* This erase must only run against the test DT's memory-backed MMC. */
+	if (CONFIG_FASTBOOT_FLASH_MMC_DEV != 0)
+		return -EAGAIN;
+	ut_assertok(uclass_get_device_by_seq(UCLASS_MMC, 0, &dev));
+	if (!device_is_compatible(dev, "sandbox,mmc") || dev_read_string(dev, "filename"))
+		return -EAGAIN;
+	ut_assertok(check_progress(uts, false));
+	ut_assertok(check_progress(uts, true));
+	return 0;
+}
+DM_TEST(dm_test_fastboot_udp_progress, UTF_SCAN_FDT);
+#endif

-- 
2.53.0

