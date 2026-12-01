Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2165A606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zAk+nniy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E50BOk54
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1FCC81EF8;
	Tue,  1 Dec 2026 21:33:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ibv0vzHc6crK; Tue,  1 Dec 2026 21:33:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BADDE81EDF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160818;
	b=IbYpEhVYOqouok93NtKKt9YWnO4inbHNX2XsDqJsV2j8sqpoJO6dzhyFvc2eC8yE10cb
	 jIIvPgFKZdjsn+dlsAPZ8nvuqUVSwTwrLVczNXZACOKhsife2VCRC0tDEsfcvhrlZLJe/
	 ZlaWEaNESjVH088Vr/P+osEWAxtvdyoIAOXE2T1HF67xjV/hV6E0AwITqVX1YSSehVthW
	 iEsauEhrbEvq8Hm3YKnDortNw68DZJM3zYbo2tp9uxCmEZ6NW7FbKW9v/vLfhhHluAozC
	 YluG58pIEFCsIbxmgCsISby3O+PyQe31NV3eC1JTXsf9+TM2E7wCj7uWkA/kvzBh7Ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160818;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=9pcvwVMeqJ5TDevFWiyZ1RjtInZjc+EDA93vih8IQ8k=;
	b=NLhRHTV1uJEVVGUHczHzD1STou4NdnhA144gF3Ez+wkZdUSLNT2pTg6cf9DJX0dT6pDC
	 XrhvZrPpF9/MQbJyAeo7uy2qkGtTONBrkX29EbCtaOR2vqHuo98Gk9ByNQZRANJ7v5mmr
	 T6uSGome2egAH6j+Q64NnqcXe3TzPtKXK6HJ1MgJDhoPBLxH1zmJPrhQkfKaB4jghmhxX
	 Gt3FkKMyX/3JvEhPdGOldGtlbagDhe9N/Y5Lij68S0vlYAf4658hPbyYCBrHnQwfrkLTD
	 ozT5sYgjVgwgaL9D35SiI/CoWiAUNjh5QZcYuAGU3X8OU3tFfO24TPsMMT8hatwMcIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160818;
	bh=9pcvwVMeqJ5TDevFWiyZ1RjtInZjc+EDA93vih8IQ8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zAk+nniyus2s4KqpPO/XCWKp62wmLnv4GrHckUf26QjHOKzWnQacnnCNUfshZjMej
	 dEmDnDM8Ash5C3xHOH7+KPSUZoLepLNePIwjhV4Tty0VmT6v8rIoJICUW7om7z7Ozc
	 0z87CONTSJ6Ez8YXGp6oXnZLs3eniRPCEmRg6UVV2UCej7Dbjrjz31VpsWHZhcdp5y
	 1C7W/YfEUJUkMiltShJC6evgqHXlJJuzbMedL1vBW6qTqIqL4CVCQk5nMgP/49EQ0e
	 YZx8D88ihbyBO4MrJTfcDaRNH+gxjYJKDZZ1hf80CnuLZVTZQIpROrwqt0yGu2zNct
	 UYnaIWBgDK++A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BADDE81EDF;
	Tue,  1 Dec 2026 21:33:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 507C8472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 370AE608D5
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WaeepDL7qcJZ for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1BCE6089F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=E50BOk54
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E1BCE6089F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:27 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-845788309b4so5633991a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160806; x=1796765606;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9pcvwVMeqJ5TDevFWiyZ1RjtInZjc+EDA93vih8IQ8k=;
 b=E50BOk54f8T34HXiFN0ua8JTek8lS+10qtcWEbKA8DPKwcZznbfMUvyxerKus+xa/N
 +kpJly5ykISzmc1BMSXuo8iRnlK76yyv+6ksl53maFp0VwL1EFMiOPo2FwZ8Ucbv3BKq
 6TuLNj0GSfmzKHPJatPKfL9GWspuXu1tVI11tvKusV/tnNrIf8w8iuHVRmUrbwvTokrO
 RsWrx4HQd/I18APGNV+DFedHPlGaBekmpp8Qvm8FlJMtOn8Fkuq5bk8KtYWPnzzKCRYQ
 Bi2cD/i0z1vtYiTT15wKIHJ7WoK6IPSyhnHtebl9xup0m1/0zbIYuAuDaNAwi34qL5ab
 LEwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160806; x=1796765606;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9pcvwVMeqJ5TDevFWiyZ1RjtInZjc+EDA93vih8IQ8k=;
 b=0qvZlWmzIZ0w27ABOYtW4u9IaO2hjc24ivVSJI3bksxoJHJL4xw3L88DTeaRkoVChx
 bf7K/FWzE1eXOphqUeY1t5REEWk63EHQtdxN03i0FLdKxpMfR3NB0J5sJgo9Mx2I0Xtu
 WvopBXJS9zLocQjAnwTIfTaQTmGIkE9UxtKAxx2U48TN9guelVJhXjKVsUd42shl/wKv
 e/Bp/YRpPwaT+jhDA1Jl3W4M1kPgzVZdy8EMiZ+TNkRqoA2fmYsLzC2HHCnWnhvuQ+Pa
 73o1Cg9rD44BSujUVbhrVTRkQz3MnU3PMe/KUdLv/FOATfAuLLZeThZ1Q586QTNpoABn
 CrCQ==
X-Gm-Message-State: APuU4Z/wa8tn4ysBuRzXDxUii2tkqTzB3NAc3ztBHQpr3fdHECgmjmDu
 aLX+HmyMQuIi/Yhh9CXRn7y4sxUjHsJVKg5aG47ASM9eS/RUNc07dvdo
X-Gm-Gg: AZFdTZfeo3QeSng9IK3rvI45daZ3sr1AKxJE4kiZuRMsuYx5n/pEw/QVrHlAmhEPnLm
 cFmTQsUeAf4Xu7eNWv7JSisAtW2agZQpD+shNyI5DW9d6HRueshpPtNFInBMKlRSs05LL1sodSs
 bDExQph6jBsrSKV34259PzZZK1Q0d0xJpWUXmdShFwmIc4rwyT3gluOujy4dDoQTfBFtveOhLB9
 tffej0zAcR9q2yErHIIZA0uKB7YwYrP0pdoZTs14dM7nCOyXznBMUPTnDt5Ocm6zCUPgxTPqxL5
 JV+3rUN21eyzAZ/CXJkJa4YyKITAIiWrH5WBVBcoCflgL5bcSpyaKUsT7NHI54pegmOqu33Km7k
 G0lRXpNCDzdtiR12LJQomV+wr/aNzukI3PW05niRspspTrLdsITFo68rkP32xDErAh0Bj54dfkj
 PTPIc9PNFdnIcnMpbQdY2lopQvAmUlsCshFMafT7f6cvOkRH38fZ4c4+nuwun0ldEXCMX3LTI4r
 yk0ceXAPUr9QEnnw0YfiirrcH0PZpt2E/htY0w5vo/kH2zGx7PgDDB5dGOGuY4CQmMS2xrvo8Al
 fR9K/CsunvwNDjLzD1t+ZIgBr6j6KcA7P/dS/8rqNNuuYBYSS76AS2BgGs9f1nDLH+d8vF6/h1b
 Ow6/ni8QIRJIGOsz4+X1nxGP6k4uzcvtUwNxdaHZMrnPVwCPqgBQ5M0UV2zWovRqI+xTrSxaa/A
 TbG4XILKIJOjv6Nnx5X0e++Cbotieafe/w2NGFcpEykF4AJzciMqfnmw==
X-Received: by 2002:a05:6830:2302:b0:862:af88:e9bc with SMTP id
 46e09a7af769-863158f0bfdmr42066818a34.7.1796160806506; 
 Tue, 01 Dec 2026 13:33:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:48 -0700
Subject: [PATCH v3 07/11] test: dm: exercise Fastboot UDP sequencing and
 retries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-7-bcde28f6d2f2@gmail.com>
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
index 5b348975e47..e987fca5c5d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1047,6 +1047,7 @@ F:	net/fastboot-udp-common.c
 F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
 F:	test/dm/fastboot.c
+F:	test/dm/fastboot_udp.c
 
 FPGA
 M:	Michal Simek <michal.simek@amd.com>
diff --git a/test/dm/Makefile b/test/dm/Makefile
index 8a6adf122d4..b7743e646a4 100644
--- a/test/dm/Makefile
+++ b/test/dm/Makefile
@@ -90,6 +90,7 @@ obj-$(CONFIG_EXTCON) += extcon.o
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

