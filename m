Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D378606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H/sp6667;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuGLGCk7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36AB760ED9;
	Thu, 17 Dec 2026 08:10:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YW9DKuYkwTUW; Thu, 17 Dec 2026 08:10:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72C1D60ED8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495003;
	b=mJqJZpCGxIXn9w6FoAP2xxrJlMiXiyplLBGmRjJBwPOPlX8zaI7KfpUCprtLqbG+xJh2
	 COVxRngfqgp5+vCWxLKZDP6Ohd30H7LG7CifAl1DrxTQvGEhAxslzkIWG5SmxOtcvZ+MC
	 4VbRxchgfpeQ1kcwM1axlueI9cYjfLXcK3aVy/8dpJOxRxpnnhbqQ9eBQxEE3o6WFwYbo
	 ilwkHahL6AeFM6aYYNtn1QyYViZP0ywkZimIHO9X66xn7tXpTXvbh94UwUEyq+J9/j0rR
	 bFhxHv4p8oE2NXPqsPPU/IJiPUtAoVeJFY0QxwQVNPkBB7c3VTuELWbA/STm/qDNtng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OYF0tFhkkL0IDtdaMaBH7TtwpLwuiSl3n3xwKcusZ5A=;
	b=Yf7eDdFjnkGi00LLYUkMxzjWYdAYpdpeEJdzpjZ0G1kzkEHWMZ6+nGaHHQUz73hI1W5z
	 8rgp73/bjTd0uPAGS2ILvp837TG6/LWNKiT2PRQpIzhnKeS23IYReC3jmSn0b+SKCRmUu
	 JxKHCJ0f2felOJHPCJ6bYoYi78emJtyQmtax774QzBh1+LFmft6Y4ezbTICIUja2Ox9M2
	 yC8O84GyhyhbNLbc7aS204+iBbHeM6fxXlPRIxT6ZtE7WZEOCiBPoVnP1/wPo0a5+d786
	 NBFSRNkn17kLfIjwHZggQ1cgn/Xm/s425uLOhPZIbEtql2HeNzxX2lnM4a7XyqNIzeg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495003;
	bh=OYF0tFhkkL0IDtdaMaBH7TtwpLwuiSl3n3xwKcusZ5A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H/sp6667W67o+2gu5tVuTD6O4bqyqJaXxa58zbd6kXrwV0V69qhDceTD7P6a56RwD
	 8KGNRKXeXTnvHbki6cyXbRL2ES5PFrBbD3FuqGWIrDk/3KovJzc240c1Cy7l7ggvqX
	 b1OcoWEneanDqmfdX0oJimM7LvJxtwnDcjLFuh9hBHedoJOBnFsKSYmtJzaxDUsW8Q
	 X/RguOY1MMQXiuvpF4eKkogVIipun/JrQEsVR+kR3jetJbtwm5b4nbvwUW/qdVTL04
	 ycghrR79i3aDPRot8zuyfbTNtTL4GO6a3eOgE1qsxjaV/m+ukA1PnAx8TP3qO0/+ey
	 OND26h21V0NAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72C1D60ED8;
	Thu, 17 Dec 2026 08:10:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 66EB0F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:10:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4CD90820E0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:10:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ObgljPDzJK8p for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:10:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AEC5581EA7
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=RuGLGCk7
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AEC5581EA7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1FE92414F2;
 Thu, 17 Dec 2026 08:09:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8243F1F00936;
 Thu, 17 Dec 2026 08:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494999;
 bh=OYF0tFhkkL0IDtdaMaBH7TtwpLwuiSl3n3xwKcusZ5A=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=RuGLGCk7eNxh/QrPm9GZf8c3g8LzpnknUPH/Jcf5K1CxIVxaHEWtRGimjriCfHmL2
 EFChLypBXv3ylNhXPHLxMVazTL2VDtORM2lsZD28ZEn9UyY63cqZmUHczCOpUP3F0x
 Gv462WppLsfKsebu7dI9Mbl7kAKNHwT2KtlI1XJ5idiYtxfnZZAPPMZC0iC3QG1iLt
 tWjEnoCEQVDDXUy75C4wcFMgXttOYGW6jkbRfeJkUdUoWGHpbTKSW+mfx/D3mVKSDv
 UrUaAPlinjWtMaMnUzgycZS1F7yOinTQ7w9sSAu8hgYp87G+F7tlMMvLKxts5JswI4
 1RAd5uBYudhtw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 4/4] tools: qcom: mkmbn: Add support to create multi-elf
From: Sumit Garg <sumit.garg@kernel.org>
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <20261124-ipq5210-v5-4-b509d2b05180@oss.qualcomm.com>
References: <20261124-ipq5210-v5-0-b509d2b05180@oss.qualcomm.com>
 <20261124-ipq5210-v5-4-b509d2b05180@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:39:42 +0530
Message-Id: <179749498246.26825.6389020635877714226.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1193;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=mUKVX3jdGq7YlANfkuL2u7MdW/4nSGqkQCjNu+HswLY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZ5xiv3m/ZqPi90izuTzHU19VzGg5dP+MTdOungkls
 Tt27Dv3vaOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAmcsKD4X/86dmaJ5b7PNiw
 lZs72W6FsqP8HAHmX/2bNy9KuFhnz/GSkeGbhcjHsqk835x71eb8Vck6velQWnYI97Mja379muN
 3xJ8JAA==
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Modify the 'bin' argument to take either a single file to convert to MBN,
> or a list of files to be combined to create a multi-elf expected by the
> boot rom.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>
> diff --git a/tools/qcom/mkmbn/mkmbn.py b/tools/qcom/mkmbn/mkmbn.py
> index da4d45b600a..7afaa463d87 100755
> --- a/tools/qcom/mkmbn/mkmbn.py
> +++ b/tools/qcom/mkmbn/mkmbn.py
> @@ -110,14 +110,32 @@ parser.add_argument(
>      "-v", dest="verbose", action="store_true", default=False, help="Verbose"
>  )
>  parser.add_argument(
> -    "bin", type=argparse.FileType("rb"), help="Binary to embed (e.g. u-boot.bin)"
> +    "bin", nargs = '+', type=argparse.FileType("rb"),
> +    help="One or more binaries to embed (e.g. u-boot.bin) or create multi-elf"
>  )
>  args = parser.parse_args()
>  verbose = args.verbose
>  
> +if (len(args.bin) > 1):		# Create multi-elf

This just concatenates the input files, there's nothing MBN or ELF specific about it.
Is there any value add to do this in mkmbn.py rather than simply a cat in the Makefile
rule that needs it?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
