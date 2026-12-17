Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238C7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qUDpqqnb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtgO0Z1y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02B758214B;
	Thu, 17 Dec 2026 08:04:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I6HgmBObAMAu; Thu, 17 Dec 2026 08:04:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 36EF48213C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494641;
	b=pP60DjQnQktcIKCpwb2EEeA0euAjjoPe04/Q1I7Nq+DKLCLn3vF0VlwjnyuCpR8MvjQA
	 ylxr8x4RRxVV7Nph4vhgOuLgpK/uudqKlllupCNGSZwx5z8MgzCMlg3WWlXFshS5cFB21
	 p3W8rrY52Vyx38TQ8Ay65+tUzq1WnTuTwJlUrNvp5Vo9M9uXxDpNd09dOingR+NjlW9G9
	 EQMk/dlIw/SpSVrNDTzI08KkrQZ57W3ewc1bLkTkc8+4Ap7+nMQKAuBSA8h4IPuNnq42K
	 dKD3GOVeqP127JCH+0Z7dujSTaBf0LYumZRsl5Kdw2nyf8Zl5EEulai2ilLHW0VrvdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VstB9X93RAEBC/wk71DtSyB/aXl7v+WuC+qL3sAKjic=;
	b=Zm9y4g43Rrg23vJAfVbQkQEFQio+tEHnFht3Zx67KVDybpVSjsBUpxIf6V59+TNwDJSM
	 MfYBhtSnRG63778ZPLNUGbhPzloSMzduC99FG0JrdJoq5nnLNZ7eZUyRP2l5IybWvZVZK
	 ZIUXiic74foBQjdz2NXtbDO1pAWtKyxbHjV0cP2JhwiFlcgFQZkZxmdxGVAPXfYEyGoFF
	 1i42yTPog0E33wFfZi4aSSwvoQ9fRdXO4BAVrRvc9fj4rii+3I6GM3rZBzc6o1dJ5xtu9
	 Nkgmn7R49b3fMe/t5cJwBIM7AIotGxM36Ld1t9xM3kj/fsKeMOmilPXM50srPwsxrBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494641;
	bh=VstB9X93RAEBC/wk71DtSyB/aXl7v+WuC+qL3sAKjic=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qUDpqqnbKcPx6uCO7I3BNGJo31u/ZbqztcWyLLEr/YOFfKnW3I5jRfcYd7BIeQ321
	 3V9Ulnzu3Ciyojw3Rv0tcqzgmG/GyYPUmG3Hg4ijBleCxnjaZ1epkI1Ua8UqAl4Eek
	 67P/O3fVoT5xau8AJKLOysW4P4MPrACEYoyAKwsX5ffQY2o4Xr5SetjB6DxJxC7eLg
	 iIEHHD/iQFXKf0fFf5D5atbWiiOAfWGgb/RXHhDhlBvD56H9g4e2cissP161G8bd2W
	 LIhr8PdrAvk8j2j0lEkU/2eCqw48vzb0P1KKJuA/BGOWZ1ZvEU5AsHb88lhWN9RLn/
	 MbN1F7rkJCCYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36EF48213C;
	Thu, 17 Dec 2026 08:04:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CCA4F25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF78D606C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FezIR6RChe3O for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:03:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 16F0560B3C
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dtgO0Z1y
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 16F0560B3C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C18984110D;
 Thu, 17 Dec 2026 08:03:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4496B1F01564;
 Thu, 17 Dec 2026 08:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494638;
 bh=VstB9X93RAEBC/wk71DtSyB/aXl7v+WuC+qL3sAKjic=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=dtgO0Z1y8nGLV2BBCxrB8lRtirUYHD7ygxyx47KXabaaOamsR/9/03JTfSFuL4oqF
 NLGL8hiUJYDFUAtLC0hS2gM8aeDrhyUNVOz4U12WRrtUtpc5H7WiPWgE/jBS2cZAe6
 mh/+UzzNw8U83WLdEr03oXVj/sGvvGikesr4Z6kzluaT2wbByb03bG1tFcg5YBoeBt
 IvruN+JExbH/AtevE7ETEaRBEjwfHh8xVMyB6MYMvLu6uDQ8hXN1AvLJ1pVxaHOT8j
 V6Ebg+6lwvHUjgMkgyBWMDSVBSa+Q4r8RYxlAh6UAmt/qy3Td2lKyaS637mgOP8BKI
 8SiFEeeQMHfSw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v10 3/3] configs: Add defconfig for ipq9650 RDP488
From: Sumit Garg <sumit.garg@kernel.org>
To: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, Johan Jonker <jbx6244@gmail.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <20261207-ipq9650-v8-v10-3-29f1e63cb1d7@oss.qualcomm.com>
References: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
 <20261207-ipq9650-v8-v10-3-29f1e63cb1d7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:33:36 +0530
Message-Id: <179749461690.26825.12721874781145724073.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=268;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=TLFi/wo+WxJEXpfO2woGyZXsBfVrchtOz3ePQNFsF1o=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp8cUXpqyMrOo13ltfo90x9Pvl5tvbGDiN7u394/pP
 k3r/YtlO0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAin1oYGe6xeMj8PBLm5dRa
 IOzfdn13pBHjo7Uzp5mveNz3QTu84T3D/8r3LuKHDLvtezYuqqvMuce/xpIjsMTqn2fF/5r5oR3
 dvAA=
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add default configuration for the IPQ9650 RDP488 board with eMMC boot
> support.
> 
> Signed-off-by: Badhrinath S <badhrinath.s@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
