Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95803606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yUcDjn5P;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ddbR4fwy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E37141096;
	Thu, 17 Dec 2026 13:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id COM--eR6h9ni; Thu, 17 Dec 2026 13:31:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8CAA441097
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514275;
	b=Eb2U6QvD4/n/7ud2AQ5f4+pu2jmffzMW3FlmAZ8ycJnwGMok8/UDzVPky7htxRdIDc7L
	 2JmiR0HxlMqJehOb5ThrgMnLWPPnkkxviUNIH2yXOQXnsFbZEA2vUWZYKPi4y/B6myDDX
	 +be7htkcp2HprSdd1j689ZVjkZrMDPVUKOZNGuMSMD/Q63v7HJBG3pxcGBVOKE378Ove9
	 RPpg2eBk7l0+PvCRZjPkldTB+mPvJkN84YBZHmwtd36362yadvWTuvOdOF999v/JOHGE/
	 YEhYK6FML5dxPQAq6n4dURDo9VP4GL3k9duvvbswMCbua8nvX25vSmaMUcVYdDynUNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/Rg+bv0g/SxaWXQY7q6mQ8KxTbfKXcjxX62Rz0griTM=;
	b=BKcf4MkcEPnuD/q60rLJZ4WRUDto7ehpa/H/Pz0VqVhFpoWyPEtyrlpwYMT85IwbE5wO
	 JGAlYVW4bRBNwjz+1/XZt9ua6EFod1yuQ5VprTrTvakqY1nFNzTmcuvR4vf+4liR1Qxdl
	 MH1n2aSQjAR6kPBVt39/nCZe0Y3704DX8EnLKqDqUQvKlXFBjtr4X1VZWlhwSu2SO45ZR
	 KxJv8t89WMmWvFHZ5iQ6CpYMcUKDzAsrMz9qVOmuWS1xu6PLsiXM8djmmt8WKtPI5ijfp
	 EYTOPR9M0JWNF22hL9GaRxIbugJWJsBYJbltkE+4KmjT0xehFIaML4r7LXZNXeX5Zog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514275;
	bh=/Rg+bv0g/SxaWXQY7q6mQ8KxTbfKXcjxX62Rz0griTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yUcDjn5PNGtwb2VjPNpGylOh0rBzB0rrNGjHB+Jy6gIw5EGbxOECgEnGQZOReNch9
	 9uQStYq2P0UVXhmYS1Y8JnqCndiR68opCDzyVkIGaC1JC58HiN7wQJQDyC6NbRrcIn
	 l6l0DOj/5HrPHnw0VHewKv10jtRWi6QORkKrnVqDpHEi55HQZb7FlwAKdOBP8S4Zht
	 HEDOZ9LFL+oHiURTJ3tPVjAIcDDSPkPa65IB4DorTQPqHflWqfQTUvAxhwKP39lMop
	 lVlK8tkQvY/P3tGCszy6XLc5xfn1tlmQPeeZxqPcfr7Wvr5F2RvGdVv1EZGCEEHs9M
	 0m/1PONP4GMiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CAA441097;
	Thu, 17 Dec 2026 13:31:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CA21AD3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BBA8B406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IieRj1s5sNTs for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8810E40722
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ddbR4fwy
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8810E40722
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:14 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c52b17b9a08so7616766b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503832; x=1798108632;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/Rg+bv0g/SxaWXQY7q6mQ8KxTbfKXcjxX62Rz0griTM=;
 b=ddbR4fwy1V1N2HeyuzkKv9bwdMar9IEqY+vj/hfdj8NjOwJGCKvH6xjP1W71Xwm0oY
 gWLqkYurHUcd41xylEj/A4AUm0utgFWWnE8iychEoXMIYv442aM2Pmwpeu9Ck6yHaJmx
 MA+bBDCnJPcczTJzVKj9ibyGDEpqMU8Wq7UE7v+C/KX2YqVmFNf3aKp734dEctPMf1es
 JaCNg/sY8x2FUOC8bulKATEmfXzU5D3ZcSGN//lthIxkWHFtZzInPdTAZ/ad1KhzjmfO
 ydxx5PwdjwofLQP/uZoxxM48q0K8JgUFWqjX8+BbXErs5BertcW7tNRwKz1EWr2UdapB
 ff0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503832; x=1798108632;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/Rg+bv0g/SxaWXQY7q6mQ8KxTbfKXcjxX62Rz0griTM=;
 b=Wynr8a+F9a3vNgwejvOiCv2hrcAieNnc5VokFyPMY/elaa/4xgxnfDGIlA20fJCmyE
 XEEZg3n7SlyE2LCCrDbeYb2pfJ0BDW3x30x0X1KH6c0GjAbr2uFZWGF6yf1kwypu3dEs
 gDlieBzsDgdmNkf8FO2DyBfa1tbvQU4Hr3hgkXmyX38m6S7FMKf10ru1MGu1R0vrcfOa
 uzjcu1mEwN3bnxkkVn49CfdJkSc9HUxm+oPEF0Lma0i7J48/SCCh+OeiPX/enIKAnqfF
 NW+Li6Gse1fa5u2Ac3l+4oywvhtSS5U0+32jatxfs1SuWyONJd4w6G9F/Dmb62fcDM4F
 FzQg==
X-Gm-Message-State: AB4q+uFBY/jmDjizQNwexSRjg8hnj/RVqxkMLSGhGiHal8TL+vROfR5F
 OZlAC5vzm7Yb805o4+KbCddsWI3kkfxHZbRbLEQuFZ0xaB4LcV+wTuvwqSNVhfXQf8NVyZWEsvH
 +fwR3
X-Gm-Gg: AZFdTZfmOjKsYvVwz/Y3o/Cy2tCnSufoIZqeLrdVLKaagvZifv8xgyYmzT6Ydf6vvb/
 o+HRmyw6REzand/3JdkyoqRok5LIOC5WO7cmb4Yrqqev50+Un2d4HqzONlSyzAmaz/43V2kbFGj
 MF4wTEN+FuroZ1UJRAWH+4k2fwl4Avf012TgUTZiqhGEP8hOHwe6DugIfWIX/Kx6QNcsIfjaBXA
 fK9I9qvEbMXFafgmNBBNv4odm9drko/5tOlaHfc6jmUiHtvnMoTF+y1te1fSD4loUM12uSAYEk+
 baHueOZNmzCUEVntVoZa9s00KRxcCOapbHZDRyN/8l56dP4kjH8PyQUeXy21UfCBSc2Qi7INYxN
 nUHVSXIrFoJUFv7SuIs+jLFXeAjzWmM9lw8iIZNjLVgqX/4xC2Soic2cyzWQq64WoyEJ+7Hv6Tr
 cP84eitz3R07vSRDwsOdnv0VQW4j2sHEdHTUTg1mxeDwXyWqIK+fdIB8mM90kebBVGF6gJo39bk
 M9A1IKjlyRrDkmGxk5COyQlRmdgTwKPanWJSyp0uaHIvf/gQnGwScZ5yqJxmGdeZOiDppadX7Jm
 C7dYJqPpfQ8rGvF5UWlcPLtSWZSDBDOEWRLNSzwcRUIc78qmCHOJkJH9oFk/qOY1kD+gZJc7BAt
 AYdFWu09xcg==
X-Received: by 2002:a17:906:94a:b0:c51:356c:2657 with SMTP id
 a640c23a62f3a-c56a35d274amr104993966b.3.1797503832190; 
 Thu, 17 Dec 2026 02:37:12 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb165bsm161628466b.33.2026.12.17.02.37.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:11 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 02/16] test: lib: ecdsa: drop the secp192r1 and secp224r1
 vectors
Date: Thu, 17 Dec 2026 11:36:39 +0100
Message-ID: <20261217103653.2814395-3-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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

TF-PSA-Crypto 1.0 removed secp192r1 and secp224r1. With Mbed TLS 4.x
ecdsa_hash_verify() does not find these curves and returns -EINVAL, so
lib_ecdsa fails:

  test/lib/ecdsa.c:433, ecdsa_test(): tv->expected == ret: Expected 0x0 (0), got 0xffffffea (-22)

Drop the 10 vectors for them. The others stay.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 test/lib/ecdsa.c | 126 -----------------------------------------------
 1 file changed, 126 deletions(-)

diff --git a/test/lib/ecdsa.c b/test/lib/ecdsa.c
index 3d5a1e1d67bd..0c71021ba7f7 100644
--- a/test/lib/ecdsa.c
+++ b/test/lib/ecdsa.c
@@ -32,132 +32,6 @@ struct ecdsa_test_vector_s {
  */
 
 static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
-	/*
-	 * secp192r1
-	 */
-	{
-	.test_name = "secp192r1 sha1",
-	.curve_name = "secp192r1",
-	.x = "AC2C77F529F91689FEA0EA5EFEC7F210D8EEA0B9E047ED56",
-	.y = "3BC723E57670BD4887EBC732C523063D0A7C957BC97C1C43",
-	.size_bits = 192,
-	.hash_type = "sha-1",
-	.hash_message = "sample",
-	.r = "98C6BD12B23EAF5E2A2045132086BE3EB8EBD62ABF6698FF",
-	.s = "57A22B07DEA9530F8DE9471B1DC6624472E8E2844BC25B64",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp192r1 sha256",
-	.curve_name = "secp192r1",
-	.x = "AC2C77F529F91689FEA0EA5EFEC7F210D8EEA0B9E047ED56",
-	.y = "3BC723E57670BD4887EBC732C523063D0A7C957BC97C1C43",
-	.size_bits = 192,
-	.hash_type = "sha-256",
-	.hash_message = "sample",
-	.r = "4B0B8CE98A92866A2820E20AA6B75B56382E0F9BFD5ECB55",
-	.s = "CCDB006926EA9565CBADC840829D8C384E06DE1F1E381B85",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp192r1 sha384",
-	.curve_name = "secp192r1",
-	.x = "AC2C77F529F91689FEA0EA5EFEC7F210D8EEA0B9E047ED56",
-	.y = "3BC723E57670BD4887EBC732C523063D0A7C957BC97C1C43",
-	.size_bits = 192,
-	.hash_type = "sha-384",
-	.hash_message = "sample",
-	.r = "DA63BF0B9ABCF948FBB1E9167F136145F7A20426DCC287D5",
-	.s = "C3AA2C960972BD7A2003A57E1C4C77F0578F8AE95E31EC5E",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp192r1 sha512",
-	.curve_name = "secp192r1",
-	.x = "AC2C77F529F91689FEA0EA5EFEC7F210D8EEA0B9E047ED56",
-	.y = "3BC723E57670BD4887EBC732C523063D0A7C957BC97C1C43",
-	.size_bits = 192,
-	.hash_type = "sha-512",
-	.hash_message = "sample",
-	.r = "4D60C5AB1996BD848343B31C00850205E2EA6922DAC2E4B8",
-	.s = "3F6E837448F027A1BF4B34E796E32A811CBB4050908D8F67",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp192r1 sha512 error",
-	.curve_name = "secp192r1",
-	.x = "AC2C77F529F91689FEA0EA5EFEC7F210D8EEA0B9E047ED56",
-	.y = "3BC723E57670BD4887EBC732C523063D0A7C957BC97C1C43",
-	.size_bits = 192,
-	.hash_type = "sha-512",
-	.hash_message = "sample",
-	.r = "4D60C5AB1996BD848343B31C00850205E2EA6922DAC2E4B8",
-	.s = "0F6E837448F027A1BF4B34E796E32A811CBB4050908D8F67",
-	.expected = -EINVAL,
-	},
-	/*
-	 * secp224r1
-	 */
-	{
-	.test_name = "secp224r1 sha1",
-	.curve_name = "secp224r1",
-	.x = "00CF08DA5AD719E42707FA431292DEA11244D64FC51610D94B130D6C",
-	.y = "EEAB6F3DEBE455E3DBF85416F7030CBD94F34F2D6F232C69F3C1385A",
-	.size_bits = 224,
-	.hash_type = "sha-1",
-	.hash_message = "sample",
-	.r = "22226F9D40A96E19C4A301CE5B74B115303C0F3A4FD30FC257FB57AC",
-	.s = "66D1CDD83E3AF75605DD6E2FEFF196D30AA7ED7A2EDF7AF475403D69",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp224r1 sha256",
-	.curve_name = "secp224r1",
-	.x = "00CF08DA5AD719E42707FA431292DEA11244D64FC51610D94B130D6C",
-	.y = "EEAB6F3DEBE455E3DBF85416F7030CBD94F34F2D6F232C69F3C1385A",
-	.size_bits = 224,
-	.hash_type = "sha-256",
-	.hash_message = "sample",
-	.r = "61AA3DA010E8E8406C656BC477A7A7189895E7E840CDFE8FF42307BA",
-	.s = "BC814050DAB5D23770879494F9E0A680DC1AF7161991BDE692B10101",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp224r1 sha384",
-	.curve_name = "secp224r1",
-	.x = "00CF08DA5AD719E42707FA431292DEA11244D64FC51610D94B130D6C",
-	.y = "EEAB6F3DEBE455E3DBF85416F7030CBD94F34F2D6F232C69F3C1385A",
-	.size_bits = 224,
-	.hash_type = "sha-384",
-	.hash_message = "sample",
-	.r = "0B115E5E36F0F9EC81F1325A5952878D745E19D7BB3EABFABA77E953",
-	.s = "830F34CCDFE826CCFDC81EB4129772E20E122348A2BBD889A1B1AF1D",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp224r1 sha512",
-	.curve_name = "secp224r1",
-	.x = "00CF08DA5AD719E42707FA431292DEA11244D64FC51610D94B130D6C",
-	.y = "EEAB6F3DEBE455E3DBF85416F7030CBD94F34F2D6F232C69F3C1385A",
-	.size_bits = 224,
-	.hash_type = "sha-512",
-	.hash_message = "sample",
-	.r = "074BD1D979D5F32BF958DDC61E4FB4872ADCAFEB2256497CDAC30397",
-	.s = "A4CECA196C3D5A1FF31027B33185DC8EE43F288B21AB342E5D8EB084",
-	.expected = 0,
-	},
-	{
-	.test_name = "secp224r1 sha512 error",
-	.curve_name = "secp224r1",
-	.x = "00CF08DA5AD719E42707FA431292DEA11244D64FC51610D94B130D6C",
-	.y = "EEAB6F3DEBE455E3DBF85416F7030CBD94F34F2D6F232C69F3C1385A",
-	.size_bits = 224,
-	.hash_type = "sha-512",
-	.hash_message = "sample",
-	.r = "074BD1D979D5F32BF958DDC61E4FB4872ADCAFEB2256497CDAC30397",
-	.s = "04CECA196C3D5A1FF31027B33185DC8EE43F288B21AB342E5D8EB084",
-	.expected = -EINVAL,
-	},
 	/*
 	 * secp256r1
 	 */
-- 
2.53.0

