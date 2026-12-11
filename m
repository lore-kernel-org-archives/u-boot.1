Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB70606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 02:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Sw0yN+C6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nObD3oSh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B8826084E;
	Fri, 11 Dec 2026 02:14:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gpDVQsNzU3ic; Fri, 11 Dec 2026 02:14:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C107560A7F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796955277;
	b=IbuJIfXOSFVuR7U/8A/ZWtyNPvVHofbKG5NGADPQ0qGRs6ypF0Bm7OtJQ/0atXr5UDV3
	 9ibjQIjM2jtH6E3nr9e9ogKdluMUtpyMktQkBmnGM1UJiQCvlY9qVTK08hEVRcF5qxLeS
	 CQw+LQoKGahrtqsqPpMCeKcuN4YsK830pP9yz7LQvOo7D+UZArpOH+YwEARBdPR0BK/Zu
	 Qu8Ca/vYfCdAgoggToretdjrGPUjoVDFBm3426hMtg+LGa+ZgQNWDm1VznTMADZCUpNCL
	 cu+xWJ+CmHrAmYHZLTPD3j1bKl3wqb9GBlmK+IbovRcx9FQFqhbdGY/r/im4IOaZ4Tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796955277;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=yuBbJi4SikP1Xejyy9vYT8fbmHsTtz5pcoNbW9EQ7Hc=;
	b=VNO8W+miLT7RDkmisExn+1jqDkYYqtX5FeFORgy4m5I1EdVIO/Yps6E/LGMeLYwl2GF+
	 YMDnjzBSQXgbyAgtrcNgCeYggCvX+31bk1mTQmWZn9kRQJsNg1R6pmIKl4iA2pq9vR4Xl
	 GwWjSnkeFSNGQ6KEBD/qnfkXRUL/+Yu6zP75/acUEbB4zYn76rA2187KNuvs5gmj5hj4j
	 rOMWtrobvEV8PExSs+Y3zJVUgvlMKjbJ9Xy6fCkTTA+4k7XtXkPSmrNSkycVyceIFuMk9
	 2IwMt5KbdgRU9zHjZ1eKqWvfxwmPqIZje/vXF14kmRo3AphFnaeNR5jRzRsvtQDoTjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796955277;
	bh=yuBbJi4SikP1Xejyy9vYT8fbmHsTtz5pcoNbW9EQ7Hc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Sw0yN+C6MlRzaw2Bg4aLqqBK9IXmy+FV8dPh2MqA3gXQOtrw0cUZDbrqtGQWfPaBC
	 zxKfQpnXnir7Ybu5eRdpHx7TJNolK+zHCAbAtuCgDC/r63XSivBJxSPDv5DQjYqMaB
	 o13lMvYoAa7h2UKMksSf5xAc9VtbDUokl2fFRVrLSkxiepm++/Rcr1/kWJRb7oxwIa
	 EztIWQV2hm9/GMJxowpo5fxoXRfDOLJWqvAGg/0sVLMUp5IrmlY2btMaiOjrhK9rSI
	 zn57W1e9CNgm4ykz9bHtNcQe/ecpeVO+84hHqa08FilSzSmbxcyOKUjNT3Dhl5OQpS
	 9wKW97qeIfesA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C107560A7F;
	Fri, 11 Dec 2026 02:14:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 53DD5325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 37D4340A8C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gq-BWaLGwDsr for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 02:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 55A964074A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=nObD3oSh
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 55A964074A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:14:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 781736133C;
 Fri, 11 Dec 2026 02:14:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B01541F0093B;
 Fri, 11 Dec 2026 02:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955260;
 bh=yuBbJi4SikP1Xejyy9vYT8fbmHsTtz5pcoNbW9EQ7Hc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=nObD3oShU5N5MMdV7WIIZ+qrFV5/pvspdBcrpWIzQXL5b1kXB76B4xMAnvJZhEGxY
 yxM2AX+6AjlMObrBMVVVKMWm4Rx6D3UGungQA4XjcRYB3lsdOzL+FbIgy8Z1ycuoVM
 EF3bPiJ6XoPcrPDeG0TVTILYDrA/EwLrl12TsLIJLobQ3/jZAxFPw+IZKdbvv9qR6i
 lKv9/S3iJV97BOqp/buUAwCupk9oqo4+EXtHlT+9PpKyL9v43YBbi6bWEXAGc7DACw
 0Z/vx9vQIGGTxb+ddmTHuwHj96c41H5WLX8ri9H6eTzDjYqQfTY7okBkIUKyMT2MzO
 N+7nJEXmW5QYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 453FD52440;
 Fri, 11 Dec 2026 02:14:19 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 11 Dec 2026 02:14:14 +0000
Subject: [PATCH 1/6] net: lwip: wget: keep the download size in 64 bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-wget-unpack-v1-1-f1224fdfb171@iav.lv>
References: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
In-Reply-To: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
To: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Adriano Cordova <adrianox@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1369; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=l4UITliyS1ICcHwQyqyuegUZYmzbC+eIDf3ak9OSjcs=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnSMeXv2Ds/r2svXb1M68b/OUJf331bt0hJTLg7rW7mn
 x+tdolLOkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEFixi+Geos/nwe4HArvvG
 TbE+RprsUonGL1cc1Zqdd7LRSeJ5qj8jw9uvDvuTH54/+9HwpOa8bSHeL6U1yiODs49FibZt3r7
 ckxUA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

wget counts the download in 64 bits, and a download through a sink can
pass 4 GiB also on a 32-bit board, but file_size, which the struct
documents as the download size, is a ulong. Make it u64 like the
counter. No caller reads it after a sink download yet; the callers that
read it after a download into memory are not affected, since such a
download fits in a ulong.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 include/net-common.h | 2 +-
 net/lwip/wget.c      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net-common.h b/include/net-common.h
index d77a0b13b54..684c1c01ddc 100644
--- a/include/net-common.h
+++ b/include/net-common.h
@@ -672,7 +672,7 @@ enum wget_http_method {
 struct wget_http_info {
 	enum wget_http_method method;
 	u32 status_code;
-	ulong file_size;
+	u64 file_size;
 	u64 buffer_size;
 	bool set_bootdev;
 	bool check_buffer_size;
diff --git a/net/lwip/wget.c b/net/lwip/wget.c
index e6c2707c4c1..508ebeb1465 100644
--- a/net/lwip/wget.c
+++ b/net/lwip/wget.c
@@ -75,7 +75,7 @@ static void wget_lwip_fill_info(struct pbuf *hdr, u16_t hdr_len, u64_t hdr_cont_
 
 static void wget_lwip_set_file_size(u64_t rx_content_len)
 {
-	wget_info->file_size = (ulong)rx_content_len;
+	wget_info->file_size = rx_content_len;
 }
 
 bool wget_validate_uri(char *uri);

-- 
2.43.0


