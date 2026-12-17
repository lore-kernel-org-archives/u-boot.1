Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8914606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gKlHBdfV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiutYG06
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D42360B36;
	Thu, 17 Dec 2026 07:03:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V7c0bZkuwXAt; Thu, 17 Dec 2026 07:03:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8229160AEE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797491002;
	b=l1JbErUKEj4ggXs7sdZDDu67vZn254Un4Ne6sjBKwJ/ub1cRHIG832xzMVrVVOhp282e
	 vyaMV2AxD5jZYbmAa0XOa0HlNjtqozM4e65KxukfXj4Ia8cYekrFf+Vp+VnounucarR9W
	 ztVt27rd7JaPqdijPPU7kmff9oLKI0xTEUlJtY29Nh8OKcU5Sm4v8nyj/9g/CTINecwM4
	 ZzatO6vJ0wE3cfGw8pHZyglnq5RbRbZNVVTpK0KgkL8Orq6gXYitxpYoepmPh3Bk+YGz2
	 PmVGNoheViFUMoatAHSJyM3Zkmu2k+XGuljZ1sKtB6bHAtYad5+Prryfzza7Ad1hzKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lfub2Dz5kVxZeCbAG88V0rp3QW4T4yZmuCyDBG5s8yE=;
	b=i8bfLnqj1b5/U00jfggG8oueN6lq4TjVBqRB7Hip2ibukzfRYSjqeQBHnjvTi5CaAnkP
	 hvH9XTrDNAd+6BamH9wWjwK9ZIxircMcY+93tTamVCFSBj+qheCr4JpnOdOtMOeIpGouC
	 93pA6U3Mursw4/1XiL79KakHS+GasxfD38xyiBnvu/UJV/Ir4+qPFkyz2QpAUmd4g6lVV
	 9hyn9uYh85yaaVUeXIZAthJJtgTWDCIQ5AyVH3XDAdi502xgaU/8L+Z+KWXRvKytK1aBc
	 MKckmtfZTyhPf3idVLmYzkF3KX7I0qlAmY706kJ+kEg2EwYsfpYpe2adoPgcQnWex0Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797491002;
	bh=lfub2Dz5kVxZeCbAG88V0rp3QW4T4yZmuCyDBG5s8yE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gKlHBdfV9y0ZG+AMLKiRK00HZRHUZv8GvEMyPtMHCG8r7yy150uy+no3AcSdzxhJv
	 /G8lNmi4P1cHoh1Ckg6RkSF9dBj6/IPIgYMu5P1tHdziCZQ/X12LxPhce8vynZpMhJ
	 elSKex5Dr8DQ+0a0u+IBtysZbLeget8naLr/tHbP6jUZgEzyd2ckm6sIu/uJiNvkiy
	 7lePxtYyIJYu3zcI6xDnSyLojg48IybyTqO3BLzyiGlgDxp7xQD8Bz37+vdJC00Sij
	 eqCNtkyhr9UzVmXS8WcQoc+uhTgZhceVO2PRIlrJOGt4gERijCjhe+KL51CW0MdM8k
	 udf2ug8nnoqPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8229160AEE;
	Thu, 17 Dec 2026 07:03:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 24B2C25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:03:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 153A240CC8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CtCwNYkUS8SK for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 72C6A40CC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LiutYG06
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 72C6A40CC7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:03:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2C4DA6017D;
 Thu, 17 Dec 2026 07:03:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3181F01568;
 Thu, 17 Dec 2026 07:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490997;
 bh=lfub2Dz5kVxZeCbAG88V0rp3QW4T4yZmuCyDBG5s8yE=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=LiutYG06SwHz7M46kQAV3uKs9jmhI7a80kOKt2M8QS3Gz0YAYON+lffNNCjKwE57h
 dFLb/Iy8blMo2ZmA+8jkU1i58Sd0uqOuoZuLOiSHgADxP4jeokEZJjsgFPqR3Rm8GR
 xXhM3XCFW+Dd1wVhSdla1seokknK40lRV8VLjzlPFHDjYQ5iNe59KVmOQRBVqSyciQ
 DIlhwf2TH7wBgn/voGGPinFwmJUXh/N9J5UG+9vnBe3M1i9+6M0TachXTOwqLXLGhQ
 nV/xHuVA+5lgrVTfUpHRZT5x37Ox+nJNYYF+dDj1B2S7olT432HAuoloRQNFbr+0im
 l+HGn5l/kjs6Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] configs: qualcomm: Add verified boot config
 fragment
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>
In-Reply-To: <20261019-verified-boot-v2-1-8fdb559574f9@oss.qualcomm.com>
References: <20261019-verified-boot-v2-1-8fdb559574f9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:33:11 +0530
Message-Id: <179749099126.26825.16873702002655027871.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=902;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=Di7G68zMNp5fMW29yt6PFp2yXrT+aImu8mP5W4q3oxg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVO40fd5VKrTBpvWxVEqZ0besUk2eyK75+TpcVn9/gM
 afggARTRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAEzEhIuR4dF1TU1GwTuLdprd
 fD/Pre3X5SL25at1/RYkVgcrhzM2LWFk+OMo8DFRvap/0aq+CF3/voKUpnvHClT4XKdO8VR3rlZ
 iBgA=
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

> Add a common configuration fragment enabling RSA-based FIT image
> signature verification and the required hash algorithms, for reuse
> across Qualcomm boards that verify a signed kernel FIT image
> (kernel + DTB + initramfs) as part of verified boot.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/board/qualcomm/qcom_verified_boot.config b/board/qualcomm/qcom_verified_boot.config
> new file mode 100644
> index 00000000000..8aff098944c
> --- /dev/null
> +++ b/board/qualcomm/qcom_verified_boot.config
> @@ -0,0 +1,6 @@
> +# Enables Verified Boot support
> +CONFIG_RSA=y

CONFIG_RSA is already implied by CONFIG_FIT_SIGNATURE, so it can be dropped. And
please describe in the commit message why RSASSA-PSS and SHA384/SHA512 are needed here.

Any reason to skip ECDSA too?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
