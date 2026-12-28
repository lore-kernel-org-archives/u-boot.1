Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E478606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 12:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fg2nET0N;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=HdqfIvRB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA8C380BD3;
	Mon, 28 Dec 2026 12:07:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OmfHeEET-r-g; Mon, 28 Dec 2026 12:07:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1E62380B1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798459652;
	b=r+jichJalBc42cMYcSHZPBdCu5lJdOx12NAt+70EDCpC2u5QtsSlDDZB59oh9HknkVXS
	 gjY+38Hj1GWw80KYP8iEfbvf1s92qT7e71ARKqkcPR+bSwysaOqpwt9GQhl76Kjy91BeT
	 Vyu8ymvvpYxQlYtf73le8i1YmgzwGkvKm6EurDOgQkK5Ek26H/ZK0z0w1R7qFpDWu5MS1
	 EGd7lT9Gp/snE8/Ybd7FRROEVP0pYYxI4ziGJzbZ6TbpCUNHtMlrHVNJ74ys8ooarUjrI
	 RpN0MpmDklLNdLhVn73mU6I3Y4sSHReQNIJFk5D3+eeCInkENncG9vFZoyFI3hVO5sQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798459652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/6UDxM/U5r2WgkQa9ZY6erTat1Lh3gtqYbv4aFdZV5c=;
	b=D6QOk+IvwZfKWiWnUFcBsKz1D3bPnPfPeh037UkMbq+iJmFDFoOlE1olGbfU9Ls6nuL9
	 +ZPrHWt1BeiflRJKyZBLRLxx3b9WeGvXLox2bRrE/F5lkKvMY4AJfLZMXy7pI6ez3SyHI
	 WNyz3opdTKiFM/xAziGnlv/foWytbx53MpyZ9Is2yxNtmjWBiKLbPt4x7Gyg3l26oJ9I6
	 5b7QXsHu0HCgV0IPTTCPipdOptI+aDiWigE7ICOXKlThelaGdv4y9Gvi9cU/b0oqpNkre
	 T1JP0HnoUr23RMvgsLuBlkkezvt+oIUHNnPQfdESytekUbrN2zJrYUg5Z/bO5GH0bGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798459652;
	bh=/6UDxM/U5r2WgkQa9ZY6erTat1Lh3gtqYbv4aFdZV5c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fg2nET0Nysjxi8Iyn1aHlS3uBzfkYpSiAG+P9zOTqbwJ7OBHVRzK0DXqSxkeeesW2
	 wTzVYiZtHiCpX46WhkhmC67bmbdIS3ryoZjOkXP1n2/g9Aa9sx2zq1H4G/GiMZSie0
	 P3qga8qKoRBXw5SmxGg6xnMuqmZgQrwZrtNDcaISaNuNNm+y4aeU5tzd+B/FAnt/ys
	 abCrc/OIahz1ddoAo1RW22dgOAMAYcL8tS/8JTNKGc1omfS70jSaPPgRR/vVO4rNB4
	 2x0vtX8DEP2HQg2SK3psflO29r3Tn/GD+FGUrC+xzqQuusKODD1GaEKIi6K1JNDLpg
	 Db2483K//x8pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E62380B1B;
	Mon, 28 Dec 2026 12:07:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C0E581A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 08:33:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6730404A8
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 08:33:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yg6bdMyfDmHg for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 08:33:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C3AF94043A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 926 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 28 Dec 2026 08:33:31 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=HdqfIvRB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.kxh839xwp2cwyl0=opxa1pd2mq8j=mvpq7xml4tb6jh@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C3AF94043A
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 08:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798445913; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=/6UDxM/U5r2WgkQa9ZY6erTat1Lh3gtqYbv4aFdZV5c=;
 b=HdqfIvRBbxwZK3nMO4ItwMZKuM1nXrN7DuapmKR959Wp2Fq+aGnCGRpMqYLA2ss9LzAPh
 i5eZsJxHBZWM918i1sKSlTNyhJCqDQtpwxsQ1vhWjJK7r85NelpApbNcUKBQ6/YqnMwVwAm
 vJRvHTd4CEZSKNw42g7WH/sNMlRwkdOIPeNGIv+baq4o7v8OlXFTJTQ+ykolUikbuWB3ltg
 sW+Ec3HIk5+HUmRnstS2EyejZb3yrAlRFbMq35L/aij6rqLaeoCFoajX6P3JF0ECQq6baC8
 N1q04bNs2SUEhH37Y+YREnMqIo+ufPaVByJkN3/oYyOlHbplhSjT84OuuP4A==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xi5vO-FnQW0hPklnI-4cQt; Mon, 28 Dec 2026 08:17:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] cmd: dfu: add support for DFU over PCI at U-Boot
 proper
From: Anshul Dalal <anshul@vominov.com>
To: Aksh Garg <a-garg7@ti.com>
Cc: trini@konsulko.com, lukma@nabladev.com, mkorpershoek@kernel.org, 
 michal.simek@amd.com, james.hilliard1@gmail.com, neil.armstrong@linaro.org, 
 quentin.schulz@cherry.de, marek.vasut+renesas@mailbox.org, 
 visitorckw@gmail.com, u-boot@lists.u-boot-project.org, danishanwar@ti.com, 
 s-vadapalli@ti.com
In-Reply-To: <20261222121651.2364425-3-a-garg7@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-3-a-garg7@ti.com>
Date: Mon, 28 Dec 2026 13:47:17 +0530
Message-Id: <179844583769.837140.12168050478737132290.b4-review@b4>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476snNftJ2H4x
X-smtpcorp-track: 4FSG-ZMwvMVD.M1UvGPJ35bY-.sKuzTQLfHr4
X-Mailman-Approved-At: Mon, 28 Dec 2026 12:07:30 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 17:46:50 +0530, Aksh Garg <a-garg7@ti.com> wrote:
> diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
> index 1cc2595eb01..b418fefc11f 100644
> --- a/drivers/dfu/Kconfig
> +++ b/drivers/dfu/Kconfig
> @@ -13,6 +13,49 @@ config DFU_OVER_TFTP
>  	bool
>  	depends on NET
>  
> +config PCI_DFU

Could we call this DFU_OVER_PCI to conform with the existing supported mediums.

-- 
Anshul Dalal <anshul@vominov.com>
