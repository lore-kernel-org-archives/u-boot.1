Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB95F606A332
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hdyp/TUl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBqSQYZ6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0D6D60E79;
	Wed, 16 Dec 2026 13:53:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bhdvFE835kNd; Wed, 16 Dec 2026 13:53:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C84460AAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429218;
	b=SCRH0ST1a8JcBSk0/HkNsv5TcnrI0KmRKFYW+fuDS7NaSo7gzdrbXRXRqHSZecSMLC5i
	 5TKaKius1Pc1fUGxOofafJnXUcJ4oASOaSZ6UtOWE1aEv0qHHJNHyx5mwJw6ci5gfa6O3
	 0H4qSpOZjR9RqQayo5tc9LpSpJlm7vFzbGKaxpCHvgjZ695aAj4OwSITR17+kZNwc81z0
	 KuLtARxV8nK8BrD9ag+ra8o5EAin9GrlBdJkwzJWlZgT4b8+aDc8ZgfRj10MM/enKHx7w
	 JO/2rhVG5m0XC8RMP+TiW9mGePf0/Ppv1+pHvPVu0byF/CDkkIIXRAZa7tt5BW3tQSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ia4z3jVRnNA0YEIvJM0HuKGUrpfnkQp0OVLstTAeDvQ=;
	b=VugASo2J2HkILEyajkHdkAhsF8Fc4hwHegvl+KnDd7miHOWvSQ+gHEW1V1D1grEbu9EG
	 xt4t+B43k2p2gJxoKFCCjllllWtt2yLxtkyTa4gSQMTcDx2VR71jvv/wD8t0JoKMypPFd
	 7LKbEKJzKcUTGpFqqifcbVbqxPPOAy/BOaTe51X03/vLnyCKteWLimG0+cbYtyyKZR8aJ
	 feooh++chDojrj1HZdQq4FJNbKeIdkZzxNHSaR49NYFphfyktFkzehqcn9pLVJgsKYRbE
	 fE3NB69hhvrpa7o2EcC6rpq0prOHISjBPmhR4ddnZe2lr5wNN9foYPPL6f5fXohywKA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429218;
	bh=Ia4z3jVRnNA0YEIvJM0HuKGUrpfnkQp0OVLstTAeDvQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hdyp/TUlGukjtGX77FMIxnDCCQnRGwlNn+OOljkK+/YqxMZjk8ukMojj0CTIWB9y0
	 +TPiEHK6Fdr541tUBUiQDldvcbXc29gKGjWLMwUXJ/tPfRcDkPz9/9LALl9sGiB/KI
	 ZzJ+2Nx2SM6iy7ehb6Pa5dRwps3Vg4FZwXjNu0iPPXlpZ5T2Tj03vJj9p7azDEJhHx
	 kx5FLOYu9lGBM3DZ4rkoSSkpF43IhM47cz9nmYTNlVBxWUcsEMhtp4DdRIAB2gMyAO
	 F7EIwbJT6T9al8SJqjq/pM10cA6V93kLOnOGsaML07GwQxWKtaIxvfxhSEtvOWSRED
	 bxtQuUzkGgzvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C84460AAD;
	Wed, 16 Dec 2026 13:53:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 28324372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:53:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 19C8940150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:53:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HNLdMoV71D8v for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:53:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E67524008E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FBqSQYZ6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E67524008E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:53:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A275261D24;
 Wed, 16 Dec 2026 13:53:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE31C1F01569;
 Wed, 16 Dec 2026 13:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429214;
 bh=Ia4z3jVRnNA0YEIvJM0HuKGUrpfnkQp0OVLstTAeDvQ=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=FBqSQYZ6FD6d8G7soda4hUWn7VgrC41JoXDUEN9oDIWhOnc4B9GJtQRtFvZ0dEgF3
 QPTGsHlTgktHEiQ3Mdiz2q1912oYnQmzbulW8nrtBubRf2K3Q4mXefcbCEfJ2VlbD0
 xQ60u3QeozfqdNgfBvRa5GtyLeFPOvJZhhf0B7zqsicm7IsORFiB1g+VrHGlFx5stc
 qvOnAvmzVq5GHh8y9RqRHCtSxoKJvZkfC0v290oHSKQ9+xsIXHHDSCqqYF9LXTYoII
 h//EdOPdmEarwoK5pgjn8byeCSrA1baIBE1iw0EVM49EkVzK4iojedjTb2M/+jxET1
 flkT9vuFQaPVA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] button: qcom-pmic: resolve linux,code labels
 during bind
From: Sumit Garg <sumit.garg@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
In-Reply-To: <20261206-qcom-pie-button-fixes-v1-2-b03b055d3792@gmail.com>
References: <20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com>
 <20261206-qcom-pie-button-fixes-v1-2-b03b055d3792@gmail.com>
Date: Wed, 16 Dec 2026 19:23:21 +0530
Message-Id: <179742920143.2855751.9196522832328163155.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1747;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=pokVkxx92/rXefXjITci/BTsToXDVQ/DRpmlu+oqXEM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVpl8X99zn9eDRGr9tE8MNpa67K82f0rjixt1ph7S5P
 1nZeSx82VHKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATsWdg+Ctr8zYodDmHgejT
 V/sfTVM0DJ3z5N3eVKbdaVdu7zDZn32PkWG9lEJUkePD/RcKLAv/lR5Z+HQ2R0/go5AXuaWPj1o
 //8EIAA==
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> button_qcom_pmic_bind() sets uc_plat->label from btn_data->label,
> which defaults to "Volume Down" for resin nodes. qcom_pwrkey_probe()
> later updates the label from the node's linux,code property, but
> button_get_by_label() matches uc_plat->label before probing the device.
> 
> On boards where resin is wired to KEY_VOLUMEUP, button_get_by_label()
> cannot find "Volume Up" until the device has already been probed.
> Check linux,code during bind so Volume Up and Volume Down labels are
> accurate before probe.
> 
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> diff --git a/drivers/button/button-qcom-pmic.c b/drivers/button/button-qcom-pmic.c
> index b823490d6d5..0e69e112a29 100644
> --- a/drivers/button/button-qcom-pmic.c
> +++ b/drivers/button/button-qcom-pmic.c
> @@ -184,6 +184,7 @@ static int button_qcom_pmic_bind(struct udevice *parent)
>  		const struct qcom_pmic_btn_data *btn_data;
>  		struct button_uc_plat *uc_plat;
>  		const char *label;
> +		u32 code;
>  
>  		if (!ofnode_is_enabled(node))
>  			continue;
> @@ -205,6 +206,16 @@ static int button_qcom_pmic_bind(struct udevice *parent)
>  		}
>  		uc_plat = dev_get_uclass_plat(dev);
>  		uc_plat->label = btn_data->label;
> +		if (!ofnode_read_u32(node, "linux,code", &code)) {
> +			switch (code) {
> +			case KEY_VOLUMEDOWN:
> +				uc_plat->label = "Volume Down";
> +				break;
> +			case KEY_VOLUMEUP:
> +				uc_plat->label = "Volume Up";
> +				break;
> +			}
> +		}

Now that the label is resolved during bind, the uc_plat->label updates in
qcom_pwrkey_probe() become redundant. Please drop them there and keep only
the key code conversion.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
