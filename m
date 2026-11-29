Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984FF606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YIemmihD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyYgDRHG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72F0E80E0B;
	Sun, 29 Nov 2026 06:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QARBCEcR-f46; Sun, 29 Nov 2026 06:55:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BCE7080D7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935311;
	b=jw2YxcykmML+uQdN8VEZO/w6Xbd29F6pqAqp2BbPM+eYxvS3s+qcCnD6EYr9+z7VbUq0
	 JDpWy1NQutzy0XIM2zbFScTExOCG65wz1go5IL4A2udZ6cP1ZLTOuJr2E5wYBP+ZPzMhQ
	 GXz6cU1i5lUNr08ZH6HTPT4TvJYh8rzDa5mebkVK4nCUT4ekuwU9ZhRUo07y7gCZJinPS
	 GXNqFaXN987NIdik1X38OAVxxWXXzTlty3sCp43m9/1CP8OrT+2eIzZJjujP+rQxDugg7
	 Hm2CEzJbC7AXhFSGa5MmS67KqQiS8z2cbODvmyjmvnrFug5/h6k8FhOzIys6QAYFtjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Zme4zIzV70aMS1bvm9pI5SnstVDixWS5A7Sql9oO1BM=;
	b=Kdowt801jE4yzaOW23NUJyUnyDGyVDDw+BNLWs07PzWRAP6c+oN0YhO4Rku0ELM3f96I
	 MG143zCo+PZ6flc8Kaj3Wr9bZhM9kQ1LjUp3j5XqgcOIuL90sex0e0k5ZRjwagskyY7Dc
	 4z7cP2HTfjm5TetXlToc5E/SWSZ1XqOvl31CUsxKvt14iMh5zBnVKdBfCvfsOXzNF02Rw
	 Wm8s1HpXGhyT73nEYT9J0/01s4onnpl/0wdUpmDfl+chhNIbIsAsqYVTvbpdhlmmozPrh
	 q7ja4vq9wmwkQt5FVThAzD2mJ0xNwTALdFrwcnY++xjKaS1pR5WkvGpwWY/iqLgyCKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935311;
	bh=Zme4zIzV70aMS1bvm9pI5SnstVDixWS5A7Sql9oO1BM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YIemmihDbuObzdCMBlC4CSFt15QxzekUOdGW9lvjmioqP958OOXsav8Amy5XgibZ6
	 S863OJJY8hAJuWC0rBP0tq1kM7mBmNrBeW8p6W25k1Gd01TiD0KKL+rLBXgSy73ls1
	 Vwt9ZbXzY6QzYUuQeQ4hIGcnowvUWYNHoBh2uPnpICR7qDQGVMS4vihQ0EZWarPqWs
	 9A4rb5ppiDWLwRfKFDaEe6/IHYGWuEZqDL3upCXiIDtinOtgBofQeyH7yhy896XfGH
	 uJX9R8M4hRE+jMCeBTE6fk+LSFDcmgGtEdAfzemytiqX/M1PFIWsyREpud7f91FRkZ
	 fb4OYHp2cuslQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BCE7080D7D;
	Sun, 29 Nov 2026 06:55:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F022FBF4
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:55:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D6CD840513
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vjye7k_GBpf4 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:55:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BB75E404EB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kyYgDRHG
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com
 [IPv6:2607:f8b0:4864:20::236])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BB75E404EB
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:59 +0000 (UTC)
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-57e468d51b1so2159428b6e.3
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935298; x=1796540098;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zme4zIzV70aMS1bvm9pI5SnstVDixWS5A7Sql9oO1BM=;
 b=kyYgDRHGzfgQoJBC2wisvN/KrJqM6A6lkD/waC0is19Hsj17t4swkYnbJ0LNZMbhYC
 AkObw5LXGT05PEXT/psn6LKzOzCi23ZQF8UyOmRxOpc8lVL44kfhjI/WaHwHZwhMgBPJ
 VojAOcJ3mtH3J2ZQYFXiIJxE+hggIsRe+Uw9atEznNFt+2viOQIzgQXub00c7qSsQftU
 B4+xJm8puCg/QGOd7PiBGMnHJYYrV/Jljrj72tyUtM5zKbObJZjb9hnybXSluiD0U3hz
 2ogiJWPrXyKb+1x0nfBRUs+1PkZrwEX68eb/t4iCT5eEB4rY2oN4AUcZ8D2dBcpQ+op0
 BeCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935298; x=1796540098;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zme4zIzV70aMS1bvm9pI5SnstVDixWS5A7Sql9oO1BM=;
 b=d78yaZ4tySwQY4dD8gmZkjuG5mvRrpgzVp1RIoyiZOv8NEHeVjOgoJHg/qOjOd6kQc
 axRlDxe96TJdc2omt6ajlQNfrkeHlba5vmqqiOpGS3DCEnR89o1kjrs/uC+ac48TbBJD
 y9OeQSW7R3m4mp4NjTUOmTiHmxwB6YBWOuSt/E0uun7cVsgYQ9e19cu6Mux2RcJo7CtX
 INP7R6HuHoxlF/JW4okpenECeisCuEeGif4IeCNihh8CHe+pc+F+H1cqZ8OhYLXJ0zck
 DZlThxJIMmQ7uFqupqJXez1J1MB5vaVk4OI9kGiJqBcs4qf2gkJ9AEtTdrRmo43mbj3B
 STVQ==
X-Gm-Message-State: APuU4Z9Fhc57nbuTEYCQJ87mscFnaczggLUDT8NaeYadZJey5kwKY3tR
 tfQZXF+kr6ynjJ5vGCmgPnOJGZuiSxRDl40QqVTMkzRALHnl2oERw7lU
X-Gm-Gg: AZFdTZf5YL1SVIN8QR+xljFsFGRizc8Bk7YB3gvFCv+qll+tpaP0ZeK2ivNzsvVzoPS
 FQJpbxODo8gD8vExZOtsWGChNxbGQWVIjaCiJG1hkv9QkYlpvi/PXcZ5hXyWlBAWUfVQF5fvUj4
 KdcNn2ejU40ol2P8yNk0uAS7AKynvUgAU2SxDkjCzNb/qjDlMaQpzA5yQ/cDx7EqMzloXelIBbz
 nYhDKUybU+OBloQETiKklrAI6bDzXKfkySssdmtIRVFigGTC4duGG7vxTgF+7hyq49HfBz6qUbI
 8kKmKKr9aptUfXtDGuFCLCa8nJi4yHFmBxqG+VREs3RE/Wqmph27/M5TRySYsQLTwEdga4hnfYf
 3TErc71WnZjE+ywDG4meePUC7ELLUnCx4U+qvI544L0kRHEiUy8mUdnhhGtsWtKRpUd8A1hfIha
 j2VjYBlrKowKeeAMAUKhTIGJQjF/UQqbM7ddtQo2FxqgN6OxN7Q/6SpHLGRSSJ7hoUoZAaHBUSE
 dEZ09Vxu8J7hDO6FcObs0Af6I7uLWBKVGR5wc0jTZGXo1jG12q3OnMDLiexe2hvwJMbZAAXSik/
 PrQuXb3jhCFIgXL0rulHDXDSXvDXhzOVw722q3Xla3p+ko5OSckT51fgOTDM6c0nIcQCpvgrJ8q
 18AcZyT8zLU8UNK2LhKFhCCd/l2+BQjQdhbMnWoajONuTF/+AYjwthPjaUYDxS9ZBauzsFuJ1f6
 UzLF1pLpRdyqaC7yFNOeMsujIBXfbweFGgnJmQxj6t2gaZe3NnekRw51Ji
X-Received: by 2002:a05:6808:19a5:b0:55c:6aa:14f7 with SMTP id
 5614622812f47-57a0a10c7e0mr31483889b6e.21.1795935298316; 
 Sat, 28 Nov 2026 22:54:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:42 -0700
Subject: [PATCH v2 11/11] test: dm: exercise Fastboot TCP framing and lwIP
 listener startup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-11-2cac7858b38f@gmail.com>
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

Feed the lwIP TCP parser streams split across segments. Verify that a
rejected oversized command can be followed by a normal command on the
same connection. Cover command lengths at the local buffer boundary and
protocol limit, along with empty frames inside downloads.

Start each enabled network Fastboot command on a fresh interface and
check that both its link-local and configured IPv6 addresses are present.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS             |   1 +
 net/lwip/fastboot_tcp.c |  58 ++++++++++++++++
 test/dm/Makefile        |   3 +
 test/dm/fastboot_tcp.c  | 180 ++++++++++++++++++++++++++++++++++++++++++++++++
 test/dm/lwip_ipv6.c     |  48 +++++++++++++
 5 files changed, 290 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b06ce122ce2..db068e555e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1055,6 +1055,7 @@ F:	net/lwip/fastboot-lwip.h
 F:	net/lwip/fastboot_tcp.c
 F:	net/lwip/fastboot_udp.c
 F:	test/dm/fastboot.c
+F:	test/dm/fastboot_tcp.c
 F:	test/dm/fastboot_udp.c
 
 FPGA
diff --git a/net/lwip/fastboot_tcp.c b/net/lwip/fastboot_tcp.c
index acd3f97464a..0be1a7c5279 100644
--- a/net/lwip/fastboot_tcp.c
+++ b/net/lwip/fastboot_tcp.c
@@ -232,6 +232,64 @@ static int process_input(struct fastboot_conn *conn)
 	return 0;
 }
 
+#if CONFIG_IS_ENABLED(UT_DM)
+int fastboot_tcp_test_stream(const u8 *data, unsigned int len,
+			     unsigned int chunk_size, char *response,
+			     unsigned int max_responses,
+			     unsigned int *response_count)
+{
+	struct fastboot_conn conn = { .action = -1, .multi = -1 };
+	unsigned int offset = 0;
+	int ret = 0;
+
+	if (!response || !response_count || !max_responses)
+		return -EINVAL;
+	if (!chunk_size)
+		chunk_size = len;
+	if (!chunk_size)
+		return -EINVAL;
+
+	*response_count = 0;
+	response[0] = '\0';
+	while (offset < len) {
+		struct pbuf *p;
+		unsigned int size = min(chunk_size, len - offset);
+
+		p = pbuf_alloc(PBUF_RAW, size, PBUF_RAM);
+		if (!p) {
+			ret = -ENOMEM;
+			break;
+		}
+		if (pbuf_take(p, data + offset, size)) {
+			pbuf_free(p);
+			ret = -ENOMEM;
+			break;
+		}
+		received(&conn, NULL, p, ERR_OK);
+		offset += size;
+
+		while (conn.rx) {
+			ret = process_input(&conn);
+			if (ret)
+				goto out;
+			if (conn.response[0]) {
+				if (*response_count == max_responses) {
+					ret = -ENOSPC;
+					goto out;
+				}
+				strlcpy(response + *response_count * FASTBOOT_RESPONSE_LEN,
+					conn.response, FASTBOOT_RESPONSE_LEN);
+				(*response_count)++;
+				conn.response[0] = '\0';
+			}
+		}
+	}
+out:
+	reset_connection(&conn);
+	return ret;
+}
+#endif
+
 int fastboot_tcp_run(void)
 {
 	struct fastboot_conn conn = {};
diff --git a/test/dm/Makefile b/test/dm/Makefile
index 56d917860d2..41acc2476af 100644
--- a/test/dm/Makefile
+++ b/test/dm/Makefile
@@ -55,6 +55,9 @@ endif
 ifeq ($(CONFIG_NET_LWIP)$(CONFIG_PROT_UDP_LWIP),yy)
 obj-y += lwip.o
 endif
+ifeq ($(CONFIG_NET_LWIP)$(CONFIG_TCP_FUNCTION_FASTBOOT),yy)
+obj-$(CONFIG_UT_DM) += fastboot_tcp.o
+endif
 ifeq ($(CONFIG_NET_LWIP)$(CONFIG_CMD_PING6),yy)
 obj-y += lwip_ipv6.o
 endif
diff --git a/test/dm/fastboot_tcp.c b/test/dm/fastboot_tcp.c
new file mode 100644
index 00000000000..4bd773f6ea1
--- /dev/null
+++ b/test/dm/fastboot_tcp.c
@@ -0,0 +1,180 @@
+// SPDX-License-Identifier: GPL-2.0+
+/* Copyright 2026 James Hilliard <james.hilliard1@gmail.com> */
+
+#include <fastboot.h>
+#include <asm/unaligned.h>
+#include <dm/test.h>
+#include <test/ut.h>
+
+extern int fastboot_tcp_test_stream(const u8 *data, unsigned int len,
+				    unsigned int chunk_size, char *response,
+				    unsigned int max_responses,
+				    unsigned int *response_count);
+
+static unsigned int fastboot_tcp_test_frame(u8 *stream, const void *data,
+					    unsigned int len)
+{
+	put_unaligned_be64(len, stream);
+	if (len)
+		memcpy(stream + sizeof(u64), data, len);
+
+	return sizeof(u64) + len;
+}
+
+static int dm_test_fastboot_tcp_stream(struct unit_test_state *uts)
+{
+	static const char command[] = "getvar:version";
+	static const char download[] = "download:00000003";
+	char response[2][FASTBOOT_RESPONSE_LEN];
+	u8 stream[64], download_buf[3];
+	unsigned int len, response_count;
+
+	/* Split the handshake, length prefix and command across TCP segments. */
+	memcpy(stream, "FB01", 4);
+	len = 4 + fastboot_tcp_test_frame(stream + 4, command,
+						  sizeof(command) - 1);
+	fastboot_init(NULL, 0);
+	ut_assertok(fastboot_tcp_test_stream(stream, len, 3, &response[0][0],
+					     ARRAY_SIZE(response),
+					     &response_count));
+	ut_asserteq(1, response_count);
+	ut_assert(!strncmp(response[0], "OKAY", 4));
+
+	/* Stream a download command and its data in differently sized chunks. */
+	memcpy(stream, "FB01", 4);
+	len = 4 + fastboot_tcp_test_frame(stream + 4, download,
+						  sizeof(download) - 1);
+	len += fastboot_tcp_test_frame(stream + len, "abc", 3);
+	fastboot_init(download_buf, sizeof(download_buf));
+	ut_assertok(fastboot_tcp_test_stream(stream, len, 11, &response[0][0],
+					     ARRAY_SIZE(response),
+					     &response_count));
+	ut_asserteq(2, response_count);
+	ut_assert(!strncmp(response[0], "DATA00000003", 12));
+	ut_assert(!strncmp(response[1], "OKAY", 4));
+	ut_asserteq_mem("abc", download_buf, sizeof(download_buf));
+
+	return 0;
+}
+
+DM_TEST(dm_test_fastboot_tcp_stream, UTF_SCAN_FDT);
+
+static int dm_test_fastboot_tcp_empty_download_frame(struct unit_test_state *uts)
+{
+	static const char download[] = "download:00000003";
+	char response[2][FASTBOOT_RESPONSE_LEN];
+	u8 stream[64], image[3];
+	unsigned int len, response_count;
+
+	memcpy(stream, "FB01", 4);
+	len = 4 + fastboot_tcp_test_frame(stream + 4, download,
+						  sizeof(download) - 1);
+	len += fastboot_tcp_test_frame(stream + len, "a", 1);
+	len += fastboot_tcp_test_frame(stream + len, NULL, 0);
+	len += fastboot_tcp_test_frame(stream + len, "bc", 2);
+
+	fastboot_init(image, sizeof(image));
+	ut_assertok(fastboot_tcp_test_stream(stream, len, 3, &response[0][0],
+					     ARRAY_SIZE(response),
+					     &response_count));
+	ut_asserteq(2, response_count);
+	ut_assert(!strncmp(response[0], "DATA00000003", 12));
+	ut_asserteq_str("OKAY", response[1]);
+	ut_asserteq_mem("abc", image, sizeof(image));
+	fastboot_init(NULL, 0);
+
+	return 0;
+}
+
+DM_TEST(dm_test_fastboot_tcp_empty_download_frame, UTF_SCAN_FDT);
+
+static int fastboot_tcp_test_oversized_command(struct unit_test_state *uts,
+					       unsigned int command_len)
+{
+	static const char next_command[] = "getvar:version";
+	static u8 stream[4 + sizeof(u64) + 4096 + sizeof(u64) +
+			  sizeof(next_command) - 1];
+	static u8 command[4096];
+	char response[2][FASTBOOT_RESPONSE_LEN];
+	unsigned int len, response_count;
+
+	memset(command, 'x', command_len);
+	memcpy(stream, "FB01", 4);
+	len = 4 + fastboot_tcp_test_frame(stream + 4, command, command_len);
+	len += fastboot_tcp_test_frame(stream + len, next_command,
+				       sizeof(next_command) - 1);
+
+	fastboot_init(NULL, 0);
+	ut_assertok(fastboot_tcp_test_stream(stream, len, 0, &response[0][0],
+					     ARRAY_SIZE(response),
+					     &response_count));
+	ut_asserteq(2, response_count);
+	ut_asserteq_str("FAILFastboot command too long", response[0]);
+	ut_asserteq_str("OKAY0.4", response[1]);
+
+	return 0;
+}
+
+static int dm_test_fastboot_tcp_long_command(struct unit_test_state *uts)
+{
+	ut_assertok(fastboot_tcp_test_oversized_command(uts, FASTBOOT_COMMAND_LEN));
+	ut_assertok(fastboot_tcp_test_oversized_command(uts, 4096));
+
+	return 0;
+}
+
+DM_TEST(dm_test_fastboot_tcp_long_command, UTF_SCAN_FDT);
+
+static int dm_test_fastboot_tcp_download_restart(struct unit_test_state *uts)
+{
+	static const char download[] = "download:00000004";
+	char response[2][FASTBOOT_RESPONSE_LEN], boot[] = "boot";
+	u8 stream[64], image[4];
+	unsigned int len, response_count;
+
+	fastboot_init(image, sizeof(image));
+	memcpy(stream, "FB01", 4);
+	len = 4 + fastboot_tcp_test_frame(stream + 4, download,
+						  sizeof(download) - 1);
+	len += fastboot_tcp_test_frame(stream + len, "old!", 4);
+	ut_assertok(fastboot_tcp_test_stream(stream, len, 7, &response[0][0],
+					     ARRAY_SIZE(response),
+					     &response_count));
+	ut_asserteq(2, response_count);
+	ut_assert(!strncmp(response[0], "DATA00000004", 12));
+	ut_assert(!strncmp(response[1], "OKAY", 4));
+	ut_asserteq_mem("old!", image, sizeof(image));
+
+	/* A new connection that drops a replacement cannot leave it bootable. */
+	memcpy(stream, "FB01", 4);
+	len = 4 + fastboot_tcp_test_frame(stream + 4, download,
+						  sizeof(download) - 1);
+	len += fastboot_tcp_test_frame(stream + len, "xy", 2);
+	ut_assertok(fastboot_tcp_test_stream(stream, len, 11, &response[0][0],
+					     ARRAY_SIZE(response),
+					     &response_count));
+	ut_asserteq(1, response_count);
+	ut_asserteq(0, fastboot_data_remaining());
+	ut_asserteq(FASTBOOT_COMMAND_BOOT,
+		    fastboot_handle_command(boot, response[0]));
+	ut_asserteq_str("FAILNo image downloaded", response[0]);
+
+	/* A later complete transfer replaces it normally. */
+	memcpy(stream, "FB01", 4);
+	len = 4 + fastboot_tcp_test_frame(stream + 4, download,
+						  sizeof(download) - 1);
+	len += fastboot_tcp_test_frame(stream + len, "new!", 4);
+	ut_assertok(fastboot_tcp_test_stream(stream, len, 5, &response[0][0],
+					     ARRAY_SIZE(response),
+					     &response_count));
+	ut_asserteq(2, response_count);
+	ut_asserteq_mem("new!", image, sizeof(image));
+	ut_asserteq(FASTBOOT_COMMAND_BOOT,
+		    fastboot_handle_command(boot, response[0]));
+	ut_asserteq_str("OKAY", response[0]);
+
+	fastboot_init(NULL, 0);
+	return 0;
+}
+
+DM_TEST(dm_test_fastboot_tcp_download_restart, UTF_SCAN_FDT);
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index 283fb38bbc8..9fa1dd3e2c5 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -1289,6 +1289,54 @@ static int dm_test_lwip_ip6_config(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_lwip_ip6_config, UTF_SCAN_FDT);
 
+#if CONFIG_IS_ENABLED(UDP_FUNCTION_FASTBOOT) || CONFIG_IS_ENABLED(TCP_FUNCTION_FASTBOOT)
+static void fastboot_sample_addr(void *arg)
+{
+	ip6_addr_t *addr = arg;
+
+	if (netif_default && ip6_addr_islinklocal(netif_ip6_addr(netif_default, 0)))
+		ip6_addr_copy(*addr, *netif_ip6_addr(netif_default, 1));
+	console_in_puts("\x03");
+}
+
+static int ip6_test_fastboot(struct unit_test_state *uts, struct ip6_test *test)
+{
+	static const char *const commands[] = {
+		CONFIG_IS_ENABLED(UDP_FUNCTION_FASTBOOT) ? "fastboot udp" : NULL,
+		CONFIG_IS_ENABLED(TCP_FUNCTION_FASTBOOT) ? "fastboot tcp" : NULL,
+	};
+	ip6_addr_t expected, addr;
+	int ret;
+
+	ut_assertok(net_init());
+	ut_assertok(env_set("ip6addr", "2001:db8::10/64"));
+	ut_assert(ip6addr_aton("2001:db8::10", &expected));
+	for (unsigned int i = 0; i < ARRAY_SIZE(commands); i++) {
+		if (!commands[i])
+			continue;
+		ut_assertnull(netif_default);
+		ip6_addr_set_zero(&addr);
+		sys_timeout(1, fastboot_sample_addr, &addr);
+		ret = run_command(commands[i], 0);
+		sys_untimeout(fastboot_sample_addr, &addr);
+		ut_asserteq(CMD_RET_FAILURE, ret);
+		ut_assert(had_ctrlc());
+		clear_ctrlc();
+		ut_assert(ip6_addr_zoneless_eq(&addr, &expected));
+		ut_assertnull(netif_default);
+	}
+
+	return 0;
+}
+
+static int dm_test_fastboot_lwip_listeners(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_fastboot);
+}
+
+DM_TEST(dm_test_fastboot_lwip_listeners, UTF_SCAN_FDT | UTF_CONSOLE);
+#endif
+
 #if CONFIG_IS_ENABLED(WGET)
 static int ip6_test_http_ports(struct unit_test_state *uts, struct ip6_test *test)
 {

-- 
2.53.0

