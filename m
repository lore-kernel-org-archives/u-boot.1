Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCD0606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 06:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NW3Of3S3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y38cmI0I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C751F81F0A;
	Thu, 17 Dec 2026 06:55:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zc9JsWxcBl7M; Thu, 17 Dec 2026 06:55:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1F36E81F0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797490524;
	b=DYfhfBfd1S6PMQ5vZVXYfz4YF/aGbFYDGakoak5o+LcwTAKqZp7Omyjefrf6ZXNBQe67
	 7FWlgedfJVXRgUmqTRues1DfwyJz/VjjNOiqpx21iM9f2AGNEinJo2pY90wyFpwY5SC2c
	 s35a25U3brsvyX23xtVS21VWl/zL6jbiXc+2V/EH4pCtRyDVItSW2l1wE7S2BroCAG/eL
	 dad3F2C0pKThoXkLbj84EVMoo3WwBsvo+FdJwb9yFoifEAV4qhCWOgwMzjJL1HyNjwhmc
	 p0K4ogcm3+TgkZ/sbY2pDqs5+SgOn5Kg6dd+Yu/eEXqzxVkAgQeYwhqxqEsVg5VvvZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797490524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8tNDYl4hCT0q7fCpQTuv18bywHFnWFsfN5Gz8m2/M2Q=;
	b=gVC2RnP+6AMSRLUtabse9c5aTtxiU2sGyLEIYPeX1/6WlEzuh31RJmZp/KXki3Jn05yO
	 hDo1w181ycUodZvrXa+ZTz5+iG5HUTH5YqXZ259gp/0aDrNZdgXK7GOrfewDnsz/mDxTt
	 pnJyq/8A8HFMQlsArTKEKciA+kjD9ot7X5VGFYULy/epBGT5ZO8PS2XQxTQJfQsQHo+zG
	 sHbmFmIVEgXH9iJ/xhHHH+m/SbsggLIlYJqjYZ/cjZLcPzKfoDdehKeDg9prz6mHBf1gq
	 qB2yvqxu3ejUnwYuWTgrQFux6c68Udu9kV9UXuTZ7UQJmia2l7Z7TiV8QtNhCW0VU3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797490524;
	bh=8tNDYl4hCT0q7fCpQTuv18bywHFnWFsfN5Gz8m2/M2Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NW3Of3S3Aut5KEIM8DTNNGBRK4Clbvq2OrQcNDQIdrezB9Er8egOqxJYTpqySLfvM
	 4IBxmWRhim5JdbQwrtlIvlPluPWt46DK2RfT1NV5w4ypj+4rnk1IKAc0roI6gqiLxQ
	 EylVRpOhbWwlwKeY6sJGmc0O8W2WN3SaYplirCQ2+RkEPn7HCQHyNoE0DJJR5+CC1R
	 d62reoWpjo+87diUkgwhqqRbXodPHcw7E0HSDDKNDrnNqLR4Qma949fC+N9HeWUqjG
	 06YBLRAVDvKsunX0I6cixBZeAzKjMXXSoEVQ5QjJjza25sJqor3zoITklsKFhDi/lp
	 RdGyG8gBSSnKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F36E81F0B;
	Thu, 17 Dec 2026 06:55:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B44A275E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:55:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9A34D40C87
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:55:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bh6Fu9dJzdrf for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 06:55:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DDC7040C56
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Y38cmI0I
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DDC7040C56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:55:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1DD0740449;
 Thu, 17 Dec 2026 06:55:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535F11F00936;
 Thu, 17 Dec 2026 06:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490520;
 bh=8tNDYl4hCT0q7fCpQTuv18bywHFnWFsfN5Gz8m2/M2Q=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Y38cmI0I5T/abtX1JKS/lOhD/TYW/mgxXc0ncb176Dkroa1U9Xp06GkEiE/9N9KUh
 rARskVfnwWAJ1pXgltKhtTj7jDlSbk9+n9USwDa0OBhBy4vzoID7xxykHGS3OuStqT
 +YW3lxa8eZVlgjOSP12MEPj9rkjyrbbFkhdUDJKooJlbZ9BMOxTY5gd2HeJjGuj0w5
 wvRRpA+RCga9CxgI7Ok1cTQsVCQqys1bYDEE15KKRHZFapzLRgBThDuUak5oF8myRm
 6jEkpjNbbHh2kii1ZBIIAOhSYMuGol9wkTy8fO+vnAmHsJNUaRqewLveuidhlFsds0
 tnd6aLAbA3NQw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] clk: qcom: sa8775p: Add QUPv3 wrapper 3 SPI clock
 support
From: Sumit Garg <sumit.garg@kernel.org>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <20261016-b4-sa8775p-qup3-spi-clk-v3-1-7b9867dbf65c@oss.qualcomm.com>
References: <20261016-b4-sa8775p-qup3-spi-clk-v3-1-7b9867dbf65c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:25:13 +0530
Message-Id: <179749051352.26825.16740090174398648175.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2385;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=D/3JDj2ywOkSIU1/Oz/wiV80sFNN0prlq+M/H8e9LPs=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV20OWf14bsrfoyUTHAy+2BJ4WVTxe/Wrtje4/c67uL
 /84/8mG/I5SFgYxLgZZMUWW1K/fpm0T+lcbanWCB2YOKxPIEAYuTgGYSF0CI0Nn5Ps3904tqVpw
 +/TlHwd+LzjGHP5NWjih6dee3n+J15/GMfyvenha0E45pj9454KQLK7ge3si7jrLx0Ru+OJnZMT
 5aAc7AA==
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add the clock RCG, gate bit definitions, and frequency table needed
> to enable and configure the SE0 (SPI) serial engine clock on QUPv3
> wrapper 3, GCC_QUPV3_WRAP3_S0_CLK. This is required to bring up the
> GENI SPI controller on QUPv3 wrapper 3, e.g. for SPI-NOR flash
> attached to that wrapper.
> 
> Also add the wrapper's M-AHB/S-AHB clock gates, and the QSPI/AGGRE-NOC
> gates that are auto-enabled alongside the SE0 clock.
> 
> The register offset, gate bits and frequency table are adapted from
> the Linux GCC driver added in commit 08c51ceb12f7 ("clk: qcom: add
> the GCC driver for sa8775p").
> 
> Reviewed-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
>
> diff --git a/drivers/clk/qcom/clock-sa8775p.c b/drivers/clk/qcom/clock-sa8775p.c
> index a7bd6c43004..9ac914802a3 100644
> --- a/drivers/clk/qcom/clock-sa8775p.c
> +++ b/drivers/clk/qcom/clock-sa8775p.c
> @@ -18,6 +18,7 @@
>  #define USB30_PRIM_MOCK_UTMI_CLK_CMD_RCGR	0x1b040
>  #define USB30_PRIM_MASTER_CLK_CMD_RCGR		0x1b028
>  #define USB3_PRIM_PHY_AUX_CMD_RCGR		0x1b06c
> +#define QUPV3_WRAP3_S0_CLK_CMD_RCGR		0xc4154
>  
>  #define UFS_PHY_AXI_CLK_CMD_RCGR		0x8302c
>  #define UFS_PHY_ICE_CORE_CLK_CMD_RCGR		0x83074
> @@ -50,7 +51,27 @@
>  #define GCC_QUPV3_WRAP2_S5_CLK_ENA_BIT BIT(9)
>  #define GCC_QUPV3_WRAP2_S6_CLK_ENA_BIT BIT(29)
>  
> +#define GCC_QUPV3_WRAP_3_S_AHB_ENA_BIT BIT(20)
>  #define GCC_QUPV3_WRAP3_S0_CLK_ENA_BIT BIT(25)
> +#define GCC_QUPV3_WRAP3_QSPI_ENA_BIT BIT(26)
> +#define GCC_QUPV3_WRAP_3_M_AHB_ENA_BIT BIT(27)
> +#define GCC_AGGRE_NOC_QUPV3_AXI_ENA_BIT BIT(28)
> +
> +/* QUP Wrapper 3 SE0 (SPI) clock frequency table */
> +static const struct freq_tbl ftbl_gcc_qupv3_wrap3_s0_clk_src[] = {
> +	F(7372800,   CFG_CLK_SRC_GPLL0_EVEN, 1, 384, 15625),
> +	F(14745600,  CFG_CLK_SRC_GPLL0_EVEN, 1, 768, 15625),
> +	F(19200000,  CFG_CLK_SRC_CXO,        1,   0,     0),
> +	F(29491200,  CFG_CLK_SRC_GPLL0_EVEN, 1, 1536, 15625),
> +	F(32000000,  CFG_CLK_SRC_GPLL0_EVEN, 1,   8,    75),
> +	F(48000000,  CFG_CLK_SRC_GPLL0,      2,   4,    25),

Why does this entry differ from Linux? Linux uses GPLL0_OUT_EVEN with no pre-divider
for 48 MHz, please keep the table same as Linux.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
