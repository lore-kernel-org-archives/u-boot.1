Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C4C606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vyTwKTls;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3pMnfW5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68ABA81EB1;
	Tue,  1 Dec 2026 21:33:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DuSYoGNEA3-X; Tue,  1 Dec 2026 21:33:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCA0181F1F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160829;
	b=UK/hsCUaTjg6chsyJp1788p3pp62sJ0Ctx8d+BfSe/Pm4AgofosqQo7Kx9yJUb/xEMCT
	 6x+chLlARSJbGVXf0pJdlM/eBu84uP2jSciO8ox8Vaiazsck2Qc3sa/7uurbLYAuawGeF
	 nfjvsg7SGVnO/q7E65MLI55vuolm31nhicx04tsf3M3geiwbCo2ahBv6IwEZw9MFlj9Yb
	 4I9e23uNaIRcnL9JyOe1A/JdvHjwdhzGoOadOrm3y12Gz0c4Ogd3cN3HlTrcFRm8qEH5p
	 qua7lp2pwE5AaYcRXILOxQ5XstilR7+kjqv4LDnmqZ4m4p3k84x332Fh99mlDggOXIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=GzuLrWI5XSo5/uiTToJDz90tlrUFXyHxv0zn/N87xZc=;
	b=jH67ZSjCCzV6ZaX3riLe9W14cX6897Sz+tOWoYmMzStOh/eEYwJLyyKkP0RAMbBVH6my
	 Bt+gpnCpevFGXgi80A9EGeJBD1/38nRNHungLA98n3tR8HNf5Kr/75XCqJZ8btUucP+6r
	 IirHJ9dsrtJWdnpl8pCv5u1eASrkr4FFuixIODD/ja27GXXzVDqv5hh1DnW5TxNG3to1G
	 B7mZ43HEMvzIoBkyE2whqOuiUl6uWiErQoFIrsIhZ6VQOUAEqWDFBGfWLEw1et+XKtZkz
	 LTy+jd8VejwI/QWcckazzJDECcFe73gjkjNAJQxvDHwV/mOONRxh4SUtOO+5FOW8i5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160828;
	bh=GzuLrWI5XSo5/uiTToJDz90tlrUFXyHxv0zn/N87xZc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vyTwKTls5zvs9c5ScSujVgEzcUl/VdiowOnH25KcqLBOed7e5TiQLJ7g6LF1IaDVH
	 1DK0bo4ipkgdnS3VDhJxSDRkGo4dzQjKyOx8gk/yXIR1D27RHupd5vgNsS7PPaQsvb
	 YSwXM5OzO3/yTf0rlkq9CkOc5H7RDc+R+1a2IKcZE9U+RUO5RUfAmRF9VP61t3VfBG
	 HMTJhFa/LwBh+hiXQcG4JcAhYUIi+V+y2mv16hegoAsPrjMcfqCJONeNdLM06QxGwL
	 79Y7Y8imQ2s+JFawyzAnaFV21DszhtdNgYZfljUh7jc3QFrHHaL4i4er7vLzTnVYDe
	 TSIvwvu1Jzsdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCA0181F1F;
	Tue,  1 Dec 2026 21:33:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F15362E4
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EE6904016B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t8au4CgIhK-V for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DEA0B4008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s3pMnfW5
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DEA0B4008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:32 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-86288992de5so8835861a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160811; x=1796765611;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GzuLrWI5XSo5/uiTToJDz90tlrUFXyHxv0zn/N87xZc=;
 b=s3pMnfW59BdG6T4h/ILrvHfYjuBYmB+VFzXStlJk2TsIxaXjLpGfpgrMmu3+psNMhq
 MH7dLkrSg/nabWXpiaeTt+Rjxx23r4RbSMGMb0xFXvOF/KrDx0TnsjjbkX6IWU11mEdB
 DsN5mOP3bdchlSFMQIy5sbFXi7zgGXqfqNf4nlaI0EtnNk2Dkd82huzWl11usxBtLEHP
 sXAsticq7esfnrIllNJSqoFSNuttTiOm20sLMSl2vje3X0EtC47N7lfFp4ROtEj/VTnO
 92I9vZqUiUt83Lu7I98pDAiVbH3/vpilPswcF81eiQ0P46PFgQxggvlbaVoi7Q5qEK7y
 pb2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160811; x=1796765611;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GzuLrWI5XSo5/uiTToJDz90tlrUFXyHxv0zn/N87xZc=;
 b=L6D4uikMqm8qxsQ/RsZQhLa89MW3MO2/uR1J0M9AWxrLnEvdKpYXumvmL46XjWFmU8
 bz2t7l3+T/dUXRAkXaH1h52+7cc1N3vlKRfR/cWqwraxji7828GmtiqqN0gSx6hqGsWV
 mOQLi2zjhYoLZl0QTDsZqvAEGveh7Qg985+P8m/FyedjqS8PkQgcxONq2GRo4E/Ij+lN
 Fq/5WuIhHWOWyrECSpzO2sJ/nt5m9K7vlg/e9u7kH2OrQEo8EUaKTdmpwl0558NTYXnF
 NT8mDI7jTBGapaBqpXVzi4FXaMlpmGAcLzBFznAGtfH10uE1Lr2SUSBuJCOCzgLD61cC
 6s0w==
X-Gm-Message-State: APuU4Z8ocN372BX/Es+ps+8PFDsNPXIJqTj1gUVhmmplOTBwaxQXhGYj
 f6zyFTLg3WLvRpv6HLu2OTM3As7rp0C1y3zT8C0NSitT4/Xa78cmx8/t
X-Gm-Gg: AZFdTZePsxKfwobwCX2i/f1FWBbVwAMPDwaWxnj71MCQok5/0shN/CGnbjh+JkVZ7Jl
 bp6GavK3UNPog5SVKQ13HH5LRaDPzaSk40RgKB46PCuBjOKAFwilWqTfmR5nM8bS91fbNxfshKi
 88fH5UuF6mCVlewG9ftk0qikR8DM6a2opYQ4IQMwDKYzswxAklZZ8LvDQvURziyy9nps+37CyaR
 vkowd1JfhT7Ti8RapZxQ9dxgyvLjbcNk4VhXEpqeLXx8gLi8Iiaf+CJfqHfD66zCNrH9xTu0Ut3
 rrGPFdgYAU7n6n0ZulkbLUJwryykzsvT1sLWiAG5yXIgLftkHYzf5fO5AVhBuia8skJdOQcDwCA
 JTVpaowaFt5libGpCRxuw+aYCwrqOB14KO9kkz3MD7zTjpxZqfbDdjfUFpifskFcTmGfxy34Kq3
 JIUZEJj64MoEe4EmeO78081EhKr+bMgBDxDLJmovVldNYFLDFcFNDuFOT7nsU+UpbivwGEceX5B
 YS1/Sj6Jn5FbgyilbX70K0LZj/HMSm29bJSfn+dJsdY2gWkLN36/sHkn+owhSBequtUWivofl6m
 XZ4ZPCHE1J0lqwJ2RFfl2V7z70L/gIly1t8WHy5ee2PPh2OI5cN5FhSCEN+W4Hd4Jp9ZAkIgyQX
 sIFy0Ar/DP8a5hqN1/aEDmm2LdfSRBUognfTvqg5+lwvd7GXW+xyrCf5NVQlCc0wJqRQp0WshgO
 InYl4SN2zu1Icn3ubYsaCXsrWFqrF20NL2CAzLy607w5u+t9EtBLtSzQ==
X-Received: by 2002:a05:6830:7297:10b0:863:5d50:714f with SMTP id
 46e09a7af769-8635d507455mr12863044a34.9.1796160811321; 
 Tue, 01 Dec 2026 13:33:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:52 -0700
Subject: [PATCH v3 11/11] test: dm: exercise Fastboot TCP framing and lwIP
 listener startup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-11-bcde28f6d2f2@gmail.com>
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
index d5f4bd706a1..b66630bb982 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1050,6 +1050,7 @@ F:	net/lwip/fastboot-lwip.h
 F:	net/lwip/fastboot_tcp.c
 F:	net/lwip/fastboot_udp.c
 F:	test/dm/fastboot.c
+F:	test/dm/fastboot_tcp.c
 F:	test/dm/fastboot_udp.c
 
 FPGA
diff --git a/net/lwip/fastboot_tcp.c b/net/lwip/fastboot_tcp.c
index 0c50c33545d..04b010f8404 100644
--- a/net/lwip/fastboot_tcp.c
+++ b/net/lwip/fastboot_tcp.c
@@ -233,6 +233,64 @@ static int process_input(struct fastboot_conn *conn)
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
index b7743e646a4..1cffb0aaddb 100644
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
index e65d560b68c..64ba48403c4 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -1347,6 +1347,54 @@ static int dm_test_lwip_ip6_config(struct unit_test_state *uts)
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

